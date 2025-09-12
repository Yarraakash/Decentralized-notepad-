import React, { useState, useEffect, useRef } from 'react';
import { Save, Download, Upload, FileText, Trash2, Plus, Search, X } from 'lucide-react';

const DecentralizedNotepad = () => {
  const [notes, setNotes] = useState([
    {
      id: 1,
      title: 'Welcome to Decentralized Notepad',
      content: 'This notepad runs entirely in your browser with no server dependencies. Your notes are stored in memory during this session.\n\nFeatures:\n• Create, edit, and delete notes\n• Search through your notes\n• Export notes as JSON\n• Import notes from JSON files\n• Auto-save as you type\n• No data leaves your device',
      lastModified: new Date().toISOString(),
      tags: ['welcome', 'features']
    }
  ]);
  
  const [activeNoteId, setActiveNoteId] = useState(1);
  const [searchQuery, setSearchQuery] = useState('');
  const [showSearch, setShowSearch] = useState(false);
  const fileInputRef = useRef(null);

  const activeNote = notes.find(note => note.id === activeNoteId);
  
  const filteredNotes = notes.filter(note =>
    note.title.toLowerCase().includes(searchQuery.toLowerCase()) ||
    note.content.toLowerCase().includes(searchQuery.toLowerCase()) ||
    note.tags.some(tag => tag.toLowerCase().includes(searchQuery.toLowerCase()))
  );

  const updateNote = (id, updates) => {
    setNotes(prev => prev.map(note => 
      note.id === id 
        ? { ...note, ...updates, lastModified: new Date().toISOString() }
        : note
    ));
  };

  const createNewNote = () => {
    const newId = Math.max(...notes.map(n => n.id)) + 1;
    const newNote = {
      id: newId,
      title: 'Untitled Note',
      content: '',
      lastModified: new Date().toISOString(),
      tags: []
    };
    setNotes(prev => [...prev, newNote]);
    setActiveNoteId(newId);
  };

  const deleteNote = (id) => {
    if (notes.length === 1) return; // Don't delete the last note
    setNotes(prev => prev.filter(note => note.id !== id));
    if (activeNoteId === id) {
      const remainingNotes = notes.filter(note => note.id !== id);
      setActiveNoteId(remainingNotes[0]?.id || notes[0]?.id);
    }
  };

  const exportNotes = () => {
    const dataStr = JSON.stringify(notes, null, 2);
    const dataBlob = new Blob([dataStr], { type: 'application/json' });
    const url = URL.createObjectURL(dataBlob);
    const link = document.createElement('a');
    link.href = url;
    link.download = `notes-${new Date().toISOString().split('T')[0]}.json`;
    link.click();
    URL.revokeObjectURL(url);
  };

  const importNotes = (event) => {
    const file = event.target.files[0];
    if (!file) return;

    const reader = new FileReader();
    reader.onload = (e) => {
      try {
        const importedNotes = JSON.parse(e.target.result);
        if (Array.isArray(importedNotes)) {
          // Merge with existing notes, updating IDs to avoid conflicts
          const maxId = Math.max(...notes.map(n => n.id));
          const newNotes = importedNotes.map((note, index) => ({
            ...note,
            id: maxId + index + 1
          }));
          setNotes(prev => [...prev, ...newNotes]);
        }
      } catch (error) {
        alert('Error importing notes: Invalid JSON file');
      }
    };
    reader.readAsText(file);
    event.target.value = '';
  };

  const formatDate = (dateString) => {
    const date = new Date(dateString);
    const now = new Date();
    const diffHours = Math.abs(now - date) / 36e5;
    
    if (diffHours < 1) return 'Just now';
    if (diffHours < 24) return `${Math.floor(diffHours)}h ago`;
    return date.toLocaleDateString();
  };

  const parseTagsFromContent = (content) => {
    const tagMatches = content.match(/#\w+/g);
    return tagMatches ? tagMatches.map(tag => tag.substring(1)) : [];
  };

  useEffect(() => {
    if (activeNote) {
      const tags = parseTagsFromContent(activeNote.content);
      if (JSON.stringify(tags) !== JSON.stringify(activeNote.tags)) {
        updateNote(activeNote.id, { tags });
      }
    }
  }, [activeNote?.content]);

  return (
    <div className="h-screen bg-gray-900 text-gray-100 flex">
      {/* Sidebar */}
      <div className="w-80 bg-gray-800 border-r border-gray-700 flex flex-col">
        {/* Header */}
        <div className="p-4 border-b border-gray-700">
          <div className="flex items-center justify-between mb-4">
            <h1 className="text-xl font-bold flex items-center gap-2">
              <FileText className="w-5 h-5" />
              Decentralized Notes
            </h1>
            <button
              onClick={createNewNote}
              className="p-2 bg-blue-600 hover:bg-blue-700 rounded-lg transition-colors"
              title="New Note"
            >
              <Plus className="w-4 h-4" />
            </button>
          </div>
          
          {/* Search */}
          <div className="flex gap-2">
            {showSearch ? (
              <div className="flex-1 flex items-center gap-2 bg-gray-700 rounded-lg px-3 py-2">
                <Search className="w-4 h-4 text-gray-400" />
                <input
                  type="text"
                  placeholder="Search notes..."
                  value={searchQuery}
                  onChange={(e) => setSearchQuery(e.target.value)}
                  className="flex-1 bg-transparent outline-none text-sm"
                  autoFocus
                />
                <button
                  onClick={() => {
                    setShowSearch(false);
                    setSearchQuery('');
                  }}
                  className="text-gray-400 hover:text-gray-200"
                >
                  <X className="w-4 h-4" />
                </button>
              </div>
            ) : (
              <button
                onClick={() => setShowSearch(true)}
                className="flex-1 flex items-center gap-2 bg-gray-700 hover:bg-gray-600 rounded-lg px-3 py-2 transition-colors"
              >
                <Search className="w-4 h-4" />
                <span className="text-sm">Search notes...</span>
              </button>
            )}
          </div>
          
          {/* Actions */}
          <div className="flex gap-2 mt-3">
            <button
              onClick={exportNotes}
              className="flex items-center gap-1 px-3 py-1.5 bg-gray-700 hover:bg-gray-600 rounded text-sm transition-colors"
              title="Export Notes"
            >
              <Download className="w-3 h-3" />
              Export
            </button>
            <button
              onClick={() => fileInputRef.current?.click()}
              className="flex items-center gap-1 px-3 py-1.5 bg-gray-700 hover:bg-gray-600 rounded text-sm transition-colors"
              title="Import Notes"
            >
              <Upload className="w-3 h-3" />
              Import
            </button>
          </div>
          
          <input
            ref={fileInputRef}
            type="file"
            accept=".json"
            onChange={importNotes}
            className="hidden"
          />
        </div>

        {/* Notes List */}
        <div className="flex-1 overflow-y-auto">
          {filteredNotes.map(note => (
            <div
              key={note.id}
              onClick={() => setActiveNoteId(note.id)}
              className={`p-4 border-b border-gray-700 cursor-pointer hover:bg-gray-750 transition-colors ${
                activeNoteId === note.id ? 'bg-gray-750 border-l-4 border-l-blue-500' : ''
              }`}
            >
              <div className="flex justify-between items-start mb-2">
                <h3 className="font-semibold truncate flex-1 mr-2">
                  {note.title || 'Untitled'}
                </h3>
                {notes.length > 1 && (
                  <button
                    onClick={(e) => {
                      e.stopPropagation();
                      deleteNote(note.id);
                    }}
                    className="text-gray-500 hover:text-red-400 transition-colors"
                    title="Delete Note"
                  >
                    <Trash2 className="w-4 h-4" />
                  </button>
                )}
              </div>
              <p className="text-sm text-gray-400 line-clamp-2 mb-2">
                {note.content.substring(0, 100)}...
              </p>
              <div className="flex justify-between items-center">
                <div className="flex flex-wrap gap-1">
                  {note.tags.slice(0, 3).map(tag => (
                    <span key={tag} className="text-xs bg-blue-900 text-blue-200 px-2 py-0.5 rounded">
                      #{tag}
                    </span>
                  ))}
                  {note.tags.length > 3 && (
                    <span className="text-xs text-gray-500">+{note.tags.length - 3}</span>
                  )}
                </div>
                <span className="text-xs text-gray-500">
                  {formatDate(note.lastModified)}
                </span>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Main Editor */}
      <div className="flex-1 flex flex-col">
        {activeNote ? (
          <>
            {/* Editor Header */}
            <div className="p-4 border-b border-gray-700 bg-gray-800">
              <input
                type="text"
                value={activeNote.title}
                onChange={(e) => updateNote(activeNote.id, { title: e.target.value })}
                className="text-2xl font-bold bg-transparent border-none outline-none w-full text-gray-100 placeholder-gray-500"
                placeholder="Note title..."
              />
              <div className="flex items-center justify-between mt-2">
                <div className="flex flex-wrap gap-1">
                  {activeNote.tags.map(tag => (
                    <span key={tag} className="text-xs bg-blue-900 text-blue-200 px-2 py-1 rounded">
                      #{tag}
                    </span>
                  ))}
                </div>
                <div className="flex items-center gap-2 text-sm text-gray-400">
                  <Save className="w-4 h-4" />
                  Auto-saved {formatDate(activeNote.lastModified)}
                </div>
              </div>
            </div>

            {/* Editor Content */}
            <div className="flex-1 p-4">
              <textarea
                value={activeNote.content}
                onChange={(e) => updateNote(activeNote.id, { content: e.target.value })}
                className="w-full h-full bg-transparent border-none outline-none resize-none text-gray-100 placeholder-gray-500 leading-relaxed"
                placeholder="Start typing your note... Use #tags to organize."
              />
            </div>
          </>
        ) : (
          <div className="flex-1 flex items-center justify-center text-gray-500">
            <div className="text-center">
              <FileText className="w-16 h-16 mx-auto mb-4 opacity-50" />
              <p>Select a note to start editing</p>
            </div>
          </div>
        )}
      </div>
    </div>
  );
};

export default DecentralizedNotepad;
