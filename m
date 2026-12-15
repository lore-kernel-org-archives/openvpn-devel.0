Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60463606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fWK2BXUy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ViX/ei1f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jq8B3rJl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q7E6FTH9QZ5Red7EYp+sc6iuHoG3m1hNudI+a6JEVjQ=; b=fWK2BXUyYUJAHM
	lB8HSJr8tVagn5A26+n+bGVp6+f90011kX/0FmpmOAu1YoglGaHh96EnNXbhL0daCqaDvJF0qGBiu
	Hw33E/oAmceNrMCU31GWHiPl9ZJMXb3jUK3STHh4GPZ+adE9VYKtcRIpKFmYv6EYN/SbudlrMBKEu
	Ryw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdVuW-000000007Xm-1PHF;
	Tue, 15 Dec 2026 17:01:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xdVuU-000000007Xf-3HWc for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZJSibrDNFVWcTo0XnnYCkzvsivbbVlVPlzLSU9DbT/s=; b=ViX/ei1fKGWQH0BPuY2h06GN63
 2Jhv0UjQ++t6mbFciNGyrcjkzZdKs2IMTuebSQ7/l1rMi4oAZmJ2J2zQ8uEYuuP8V5GU2nDyWbAav
 8tIE/AFWUwlTkVQwAcAk3ydcBBo0lYbBiVhdalIsOT9qITnPctnWawwr5ywr2uD0gr04=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZJSibrDNFVWcTo0XnnYCkzvsivbbVlVPlzLSU9DbT/s=; b=Jq8B3rJletXxnki5cQ8srNp3SH
 vjKao+tJ++8YOg7yOtCeWUPXsrdEGoEAr9WOJDnXaOgPCkqxLtBnDHnKC5WSNA+RnJYd/qK6FA6+v
 xqgtoVmf0qlxm03p1zYI2srxXGgQ28EX0y81sR769O4S8J74ij9ihx9E52ks0ZnlODvI=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdVuR-000000004dh-1n8n for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:01:54 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BFH1iic021525
 for <openvpn-devel@lists.sourceforge.net>; Tue, 15 Dec 2026 18:01:44 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BFH1iBd021524
 for openvpn-devel@lists.sourceforge.net; Tue, 15 Dec 2026 18:01:44 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Tue, 15 Dec 2026 18:01:38 +0100
Message-ID: <20261215170143.21510-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
References: <gerrit.1797242933000.Ibd7347fbff1c491a78a4c7c78b57b47095e484f3@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xdVuR-000000004dh-1n8n
Subject: [Openvpn-devel] [PATCH v2] CMake: add compiler and linker hardening
 flags
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aravind O R <aravindor@gmail.com>

Add the hardening flags that configure adds since commit fe4f98d8
("configure: add compiler and linker hardening flags") to the CMake
build, so that CMake builds for Linux, the other Unix systems and
Android get the flags that configure adds, where the toolchain accepts
them (_FORTIFY_SOURCE in Release only, see below):

  -D_FORTIFY_SOURCE=3 (or 2), in the Release configuration only
  -fstack-protector-strong
  -fstack-clash-protection
  -fcf-protection=full (x86) or -mbranch-protection=standard (arm64)
  -Wl,-z,relro -Wl,-z,now
  -Wl,-z,noexecstack

-DENABLE_HARDENING=OFF leaves them out, like --disable-hardening.
The checks are in contrib/cmake/hardening.cmake, which CMakeLists.txt
includes.

The checks are the ones from configure: a flag is used if a small
program with a stack buffer and fortified libc calls compiles and
links with -Werror and with no "warning:" in the output. That catches
the GNU ld and lld warnings about an unknown -z option. configure
rejects any output on stderr; here FAIL_REGEX rejects any "warning:",
in the C locale (as check_linker_flag() does) because GNU ld
translates its warnings. check_linker_flag() itself is not used: it
needs CMake 3.18, and it accepts -Wl,-z,bogus with GNU ld 2.47 and
lld, as it only looks for the flag as written followed by "ignored".
The -fcf-protection and -mbranch-protection rules (left to the user
if CC or the C flags already set them, x86 and arm64 only) are the
same. As in configure, the checks run on every configure, because
their result depends on the flags. try_compile() compiles with -c
before linking, so the clang behaviour fixed for configure in 5e09c18a
does not come up here.

The accepted flags go in front of CMAKE_C_FLAGS, CMAKE_C_FLAGS_RELEASE
(for _FORTIFY_SOURCE) and CMAKE_*_LINKER_FLAGS, so options set there by
the user take precedence. A _FORTIFY_SOURCE setting in CMAKE_C_FLAGS
comes before the Release flags in the build, so the check sees it
first: with -U_FORTIFY_SOURCE or another level the flag is left out,
and with the same level it only repeats the define.

_FORTIFY_SOURCE goes into CMAKE_C_FLAGS_RELEASE only, and all checks
use the Release flags: glibc warns about _FORTIFY_SOURCE without
optimization (Debug, or no build type), and the ASAN configuration
must not have it. RelWithDebInfo and MinSizeRel do not get it, because
the checks do not see their flags: an -O0 there would break a
USE_WERROR build. In configure it depends on the optimization in
CFLAGS instead. The Android NDK adds -D_FORTIFY_SOURCE=2 itself.

Windows builds do not change. MSVC has its own flags. MinGW is left
alone as in configure: there -fstack-protector-strong links, but the
executable then imports libssp-0.dll (gcc 13 and mingw-w64 11 on
Ubuntu 24.04), and the PE linker has no -z options.

Tested on Manjaro (Arch based; gcc 16, clang 23, GNU ld and lld,
cmake 4.4), Ninja Multi-Config and single-config Ninja:
- the Release, Debug and ASAN builds with USE_WERROR have no new
  warnings (the gcc ASAN build fails on master too: -Wsign-conversion
  in proto.c and ssl_verify_openssl.c)
- ctest passes
- the Release binary has GNU_RELRO, BIND_NOW, a non-executable stack,
  a stack protector and fortified calls
- -U_FORTIFY_SOURCE, -O0 in the Release flags and -fsanitize=address
  drop _FORTIFY_SOURCE, also when changed in an existing build
  directory
- -fno-stack-protector, -Wl,-z,lazy and -fcf-protection=branch from
  the user take precedence
- a -z option that the linker only warns about is rejected, with GNU
  ld (also in a German locale) and with lld

Compared with master, with gcc and clang, Release and Debug, there are
no new warnings and ctest passes on:
- Ubuntu 24.04 (cmake 3.28) and Debian 12 (cmake 3.25), with
  USE_WERROR
- Alpine 3.22 (musl), without USE_WERROR, because master does not
  build there with it

Also tested:
- cmake 3.14.7 on Ubuntu 24.04, with BUILD_TESTING=OFF because the
  unit tests use cmake_path()
- Android arm64-v8a with NDK 28.2, using the command from the
  "android" GitHub job: no warnings, as on master, for the default
  build type (RelWithDebInfo, which keeps the NDK's own
  -D_FORTIFY_SOURCE=2) and for Release

Not tested: macOS, the BSDs, and MinGW (no change there).

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Ibd7347fbff1c491a78a4c7c78b57b47095e484f3
Signed-off-by: Aravind O R <aravindor@gmail.com>
Acked-by: Frank Lichtenheld <frank@lichtenheld.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2426
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2426
This mail reflects revision 2 of this Change.

Acked-by according to Gerrit (reflected above):
Frank Lichtenheld <frank@lichtenheld.com>

        
diff --git a/CMakeLists.txt b/CMakeLists.txt
index d9a0369..b655d9a 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -40,6 +40,7 @@
 option(ENABLE_LZO "BUILD with lzo" ON)
 option(ENABLE_PKCS11 "BUILD with pkcs11-helper" ON)
 option(USE_WERROR "Treat compiler warnings as errors (-Werror)" ON)
+option(ENABLE_HARDENING "Add compiler and linker hardening flags (except on Windows)" ON)
 option(FAKE_ANDROID "Target Android but do not use actual cross compile/Android cmake to build for simple compile checks on Linux")
 option(ENABLE_DEBUG "Enable building with debug" OFF)
 
@@ -131,6 +132,13 @@
     endif ()
 endif ()
 
+# Hardening flags for GCC and Clang, see contrib/cmake/hardening.cmake.
+# MSVC has its own above. MinGW is left alone as in configure: there
+# -fstack-protector-strong can make the executables depend on libssp-0.dll.
+if (ENABLE_HARDENING AND NOT WIN32)
+    include(${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/hardening.cmake)
+endif ()
+
 find_package(Python3 REQUIRED COMPONENTS Interpreter)
 execute_process(
     COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/contrib/cmake/parse-version.m4.py ${CMAKE_CURRENT_SOURCE_DIR}/version.m4
diff --git a/contrib/cmake/hardening.cmake b/contrib/cmake/hardening.cmake
new file mode 100644
index 0000000..3587bed
--- /dev/null
+++ b/contrib/cmake/hardening.cmake
@@ -0,0 +1,142 @@
+#
+#  OpenVPN -- An application to securely tunnel IP networks
+#             over a single UDP port, with support for SSL/TLS-based
+#             session authentication and key exchange,
+#             packet encryption, packet authentication, and
+#             packet compression.
+#
+#  Copyright (C) 2026 OpenVPN Inc <sales@openvpn.net>
+#  Copyright (C) 2026 Aravind O R <aravindor@gmail.com>
+#
+#  This program is free software; you can redistribute it and/or modify
+#  it under the terms of the GNU General Public License version 2
+#  as published by the Free Software Foundation.
+#
+#  This program is distributed in the hope that it will be useful,
+#  but WITHOUT ANY WARRANTY; without even the implied warranty of
+#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+#  GNU General Public License for more details.
+#
+#  You should have received a copy of the GNU General Public License along
+#  with this program; if not, see <https://www.gnu.org/licenses/>.
+#
+
+include(CheckCSourceCompiles)
+
+# Hardening flags for GCC and Clang: the same flags and checks as in
+# configure.ac, see the comment there for why each flag is used or left
+# out. CMakeLists.txt includes this when ENABLE_HARDENING is ON, except
+# on Windows.
+#
+# A flag is only used if a small program with a stack buffer and calls to
+# fortified libc functions still compiles and links with -Werror and
+# without "warning:" in the output, which also catches linker warnings
+# (GNU ld and lld only warn about an unknown -z option). The checks run on
+# every configure, as the result depends on the flags. The accepted flags
+# go in front of CMAKE_C_FLAGS and CMAKE_*_LINKER_FLAGS, so a choice made
+# there by the user (e.g. -fno-stack-protector or -Wl,-z,lazy) takes
+# precedence; add_compile_options() and add_link_options() would come
+# after it. _FORTIFY_SOURCE needs optimization and can hide an overflow
+# from ASan, so it is only added to the Release flags, and all flags are
+# checked with those.
+function(check_hardening_flag kind flag prologue)
+    string(MAKE_C_IDENTIFIER "HARDENING${flag}" result)
+    unset(${result} CACHE)
+    set(CMAKE_TRY_COMPILE_CONFIGURATION Release)
+    set(CMAKE_TRY_COMPILE_TARGET_TYPE EXECUTABLE)
+    set(c_flags "${HARDENING_FORTIFY_FLAG} ${HARDENING_C_FLAGS}")
+    set(linker_flags "${HARDENING_LINKER_FLAGS}")
+    if (kind STREQUAL "ldflags")
+        string(APPEND linker_flags " ${flag}")
+    else ()
+        string(APPEND c_flags " ${flag}")
+    endif ()
+    set(CMAKE_C_FLAGS "-Werror ${c_flags} ${CMAKE_C_FLAGS}")
+    set(CMAKE_EXE_LINKER_FLAGS "${linker_flags} ${CMAKE_EXE_LINKER_FLAGS}")
+    # The warnings are translated, so check in the C locale like
+    # check_linker_flag() does.
+    foreach (var LC_ALL LC_MESSAGES LANG)
+        set(saved_${var} "$ENV{${var}}")
+        set(ENV{${var}} C)
+    endforeach ()
+    check_c_source_compiles("${prologue}
+#include <stdio.h>
+#include <string.h>
+int main(int argc, char **argv)
+{
+    char buf[16];
+    snprintf(buf, sizeof(buf), \"%s\", argv[0]);
+    memcpy(buf, argv[0], (size_t)argc);
+    return buf[0];
+}" ${result} FAIL_REGEX "warning:")
+    foreach (var LC_ALL LC_MESSAGES LANG)
+        set(ENV{${var}} "${saved_${var}}")
+    endforeach ()
+    if (${result})
+        if (kind STREQUAL "fortify")
+            set(HARDENING_FORTIFY_FLAG "${flag}" PARENT_SCOPE)
+        elseif (kind STREQUAL "ldflags")
+            set(HARDENING_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} ${flag}" PARENT_SCOPE)
+        else ()
+            set(HARDENING_C_FLAGS "${HARDENING_C_FLAGS} ${flag}" PARENT_SCOPE)
+        endif ()
+    endif ()
+endfunction()
+
+set(HARDENING_C_FLAGS "")
+set(HARDENING_FORTIFY_FLAG "")
+set(HARDENING_LINKER_FLAGS "")
+# Level 3 needs GCC 12 or clang 9, so fall back to 2. Not added when
+# the flags already set another level or -U_FORTIFY_SOURCE, or for ASan.
+foreach (level 3 2)
+    check_hardening_flag(fortify -D_FORTIFY_SOURCE=${level} "
+#if !defined(_FORTIFY_SOURCE) || _FORTIFY_SOURCE != ${level}
+#error _FORTIFY_SOURCE is set elsewhere
+#endif
+#if defined(__SANITIZE_ADDRESS__)
+#error ASan build
+#elif defined(__has_feature)
+#if __has_feature(address_sanitizer)
+#error ASan build
+#endif
+#endif")
+    if (HARDENING_FORTIFY_FLAG)
+        break ()
+    endif ()
+endforeach ()
+check_hardening_flag(cflags -fstack-protector-strong "")
+check_hardening_flag(cflags -fstack-clash-protection "")
+# As in configure: left to the user if CC or the C flags already set
+# them, and each only tried on x86 or arm64.
+set(user_c_flags "${CMAKE_C_COMPILER_ARG1} ${CMAKE_C_FLAGS}")
+foreach (config ${CMAKE_CONFIGURATION_TYPES} ${CMAKE_BUILD_TYPE})
+    string(TOUPPER "${config}" config)
+    string(APPEND user_c_flags " ${CMAKE_C_FLAGS_${config}}")
+endforeach ()
+if (user_c_flags MATCHES "-fcf-protection")
+    message(STATUS "Not adding -fcf-protection=full, set by the user")
+else ()
+    check_hardening_flag(cflags -fcf-protection=full "
+#if !defined(__x86_64__) && !defined(__i386__)
+#error not x86
+#endif")
+endif ()
+if (user_c_flags MATCHES "-mbranch-protection")
+    message(STATUS "Not adding -mbranch-protection=standard, set by the user")
+else ()
+    check_hardening_flag(cflags -mbranch-protection=standard "
+#if !defined(__aarch64__)
+#error not arm64
+#endif")
+endif ()
+check_hardening_flag(ldflags -Wl,-z,relro "")
+check_hardening_flag(ldflags -Wl,-z,now "")
+check_hardening_flag(ldflags -Wl,-z,noexecstack "")
+string(STRIP "${HARDENING_C_FLAGS}" HARDENING_C_FLAGS)
+string(STRIP "${HARDENING_LINKER_FLAGS}" HARDENING_LINKER_FLAGS)
+message(STATUS "Hardening flags: ${HARDENING_C_FLAGS}; Release configuration only: ${HARDENING_FORTIFY_FLAG}; linker: ${HARDENING_LINKER_FLAGS}")
+set(CMAKE_C_FLAGS "${HARDENING_C_FLAGS} ${CMAKE_C_FLAGS}")
+set(CMAKE_C_FLAGS_RELEASE "${HARDENING_FORTIFY_FLAG} ${CMAKE_C_FLAGS_RELEASE}")
+foreach (type EXE SHARED MODULE)
+    set(CMAKE_${type}_LINKER_FLAGS "${HARDENING_LINKER_FLAGS} ${CMAKE_${type}_LINKER_FLAGS}")
+endforeach ()


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
