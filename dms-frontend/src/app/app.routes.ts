import { Routes } from '@angular/router';
import { AuthGuard } from './guards/auth.guard';

export const routes: Routes = [
  { path: '', redirectTo: '/documents', pathMatch: 'full' },
  { path: 'login', loadComponent: () => import('./components/login/login.component').then(m => m.LoginComponent) },
  { path: 'register', loadComponent: () => import('./components/register/register.component').then(m => m.RegisterComponent) },
  { 
    path: 'documents', 
    loadComponent: () => import('./components/document-list/document-list.component').then(m => m.DocumentListComponent),
    canActivate: [AuthGuard]
  },
  { 
    path: 'documents/new', 
    loadComponent: () => import('./components/document-form/document-form.component').then(m => m.DocumentFormComponent),
    canActivate: [AuthGuard]
  },
  { 
    path: 'documents/:id/edit', 
    loadComponent: () => import('./components/document-form/document-form.component').then(m => m.DocumentFormComponent),
    canActivate: [AuthGuard]
  },
  { path: '**', redirectTo: '/documents' }
];
