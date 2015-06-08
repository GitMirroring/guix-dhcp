;;; GNU Guix DHCP Client.
;;;
;;; Copyright 2015 Free Software Foundation, Inc.
;;;
;;; This program is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; This program is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with this program.  If not, see <http://www.gnu.org/licenses/>.
					
(add-to-load-path (string-append (dirname (current-filename))
				 "/.."))

(define-module (test-dhcp-messages))

(use-modules (srfi srfi-64)
	     ((guix build syscalls) #:select (all-network-interfaces))
	     (dhcp interfaces)
	     (dhcp messages)
	     (dhcp options names)
	     (oop goops)
	     (rnrs bytevectors))

(define netif
  (make-network-interface
   (car
    (retain-ethernet-interfaces
     (all-network-interfaces)))
   'DHCP-INIT))

(define msg
  (make-dhcpdiscover netif (make-vector 256 #nil)))

(test-begin "dhcp-messages")

(test-eq "message-type"
	 (map-type-to-code 'DHCPDISCOVER)
	 (bytevector-u8-ref (message-type msg) 0))

(define serialized (serialize-dhcp-message msg))

;(define deserialized (deserialize-dhcp-message msg))

(test-end)

(exit (zero? (test-runner-fail-count (test-runner-current))))
