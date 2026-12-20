Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163D8606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 09:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Kk1Xap6T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AH+sUsgt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tfcn7/NX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sxtcz5KPPNnPF9oOjPM1iLM+V745JXmc96rRd95Bzds=; b=Kk1Xap6TmxuPYR
	h/LKabGHqQAWoSBDq48UPueiYyk1t5+9Sz9H010fwII6utf5oikDvJ4DN6BexOLbGshjayR/6XuZJ
	ZtQeMmS40n3FuwKNFVQGGV8SpR/MdUHbkR8P+RRNO0B3KMMp4V+TAEAGKWhWLVR3MfHmP4vmcbXXv
	PeE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfDPe-000000006os-3CSS;
	Sun, 20 Dec 2026 09:41:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xfDPd-000000006ok-0iHS for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 09:41:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L3IKAQE1rOx07sXxHAq45lnpqHNTcJN/T1GI4XXBKiE=; b=AH+sUsgtlznpab2dWCD5UYSFm2
 idKwVqOMG6VSLhtKvlvKhBRGH3M5Z1PrCre00qffBkmetKuiwRZYq47gOVL0d0sPcXUO8O93vXpc1
 GTYhcnw11Zq9suMkgX/xe8yYAIdC5GG76Ro+Lg0OMCSAr7TJLDwDn3SHT6BkuhAbPhwE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=L3IKAQE1rOx07sXxHAq45lnpqHNTcJN/T1GI4XXBKiE=; b=Tfcn7/NXn9NP6whVGdCH6o8dWu
 iqeWg1KGJi1Xumv7gzqPaw4h8Uws/QbGnMdnmOmVkS4tWpBnJ455hkrrPDRCttSrzHRPi2CydUGdr
 iR4f0GObA9d5WQD2KUUFePDur0oBw4hMQDTmkY6USr2pxIeNZN2M+5AG7FYxD4ah1ggc=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfDPb-000000000jI-0PJE for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 09:41:05 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BK9et7Y007032
 for <openvpn-devel@lists.sourceforge.net>; Sun, 20 Dec 2026 10:40:55 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BK9etjY007031
 for openvpn-devel@lists.sourceforge.net; Sun, 20 Dec 2026 10:40:55 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 20 Dec 2026 10:40:49 +0100
Message-ID: <20261220094055.7017-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
References: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xfDPb-000000000jI-0PJE
Subject: [Openvpn-devel] [PATCH v5] Keep the outgoing control packet in a
 buffer owned by tls_multi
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alejandro Pacheco <alepacheco99@gmail.com>

tls_multi_process() returns the outgoing control packet in to_link.
Until now to_link pointed into memory owned by a session or key state:
the reliable send buffer, ks->ack_write_buf, or the tls_wrap or
tls_wrap_reneg work buffer.  When that session or key state was freed
or reset before the packet was written to the link, to_link was left
pointing to freed memory.  This caused CVE-2023-46850, CVE-2026-40215,
CVE-2026-12996, CVE-2026-13117 and CVE-2026-84471.

The fixes so far added check_session_buf_not_used() and
check_keystate_buf_not_used(), which compare to_link against a list of
the buffers of a session or key state before it is freed and drop the
packet on a match.  This only works as long as the list names every
buffer a packet can end up in and every caller that frees a session or
key state passes to_link down: key_state_soft_reset() is called without
it from tls_pre_decrypt() and tls_session_soft_reset().

Fix the ownership instead.  write_control_auth() now copies the
finished packet into a buffer the caller owns, and tls_multi_process()
returns it in multi->to_link_buf, which lives as long as the tls_multi,
like multi->to_link_addr already does for the address.  Freeing or
moving sessions and key states no longer affects a pending packet, so
the checks and the to_link parameters of key_state_free(),
tls_session_free(), move_session(), reset_session() and
key_state_soft_reset() are removed.  A packet that is pending when its
session is freed is now sent instead of dropped; the peer handles it
like any late packet of that session.

The copy costs one memcpy of a control channel packet.  The new unit
test checks that the packet written by write_control_auth() stays
intact and valid after the buffers it was built from are overwritten,
with no wrapping, tls-auth and tls-crypt.

Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
Signed-off-by: Alejandro Pacheco <alepacheco99@gmail.com>
Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2002
---

This change was reviewed on Gerrit and approved by at least one
developer. I request to merge it to master.

Gerrit URL: https://gerrit.openvpn.net/c/openvpn/+/2002
This mail reflects revision 5 of this Change.

Acked-by according to Gerrit (reflected above):

        
diff --git a/src/openvpn/ssl.c b/src/openvpn/ssl.c
index acdc7e5..c8543c1 100644
--- a/src/openvpn/ssl.c
+++ b/src/openvpn/ssl.c
@@ -98,14 +98,6 @@
 
 #endif /* ifdef MEASURE_TLS_HANDSHAKE_STATS */
 
-/* forward decleration since tls_process needs this function prototype */
-static void
-check_session_buf_not_used(struct buffer *to_link, struct tls_session *session);
-
-static void
-check_keystate_buf_not_used(struct buffer *to_link, const struct key_state *ks);
-
-
 /**
  * Limit the reneg_bytes value when using a small-block (<128 bytes) cipher.
  *
@@ -918,15 +910,10 @@
  *                       cleaned up.
  * @param clear        - Whether the memory allocated for the \a ks object
  *                       should be overwritten with 0s.
- *
- * @param to_link      - if not NULL, check that the buffer does not contain
- *                       any pointer to one of the internal structs of ks
  */
 static void
-key_state_free(struct key_state *ks, bool clear, struct buffer *to_link)
+key_state_free(struct key_state *ks, bool clear)
 {
-    check_keystate_buf_not_used(to_link, ks);
-
     ks->state = S_UNDEF;
 
     key_state_ssl_free(&ks->ks_ssl);
@@ -1075,14 +1062,10 @@
  *                       object should be overwritten with 0s. This
  *                       implicitly sets many states to 0/false,
  *                       e.g. the validity of the keys in the structure
- * @param to_link      - if not NULL, check that the buffer does not contain
- *                       any pointer to one of the internal structs of ks
- *
  */
 static void
-tls_session_free(struct tls_session *session, bool clear, struct buffer *to_link)
+tls_session_free(struct tls_session *session, bool clear)
 {
-    check_session_buf_not_used(to_link, session);
     tls_wrap_free(&session->tls_wrap);
     tls_wrap_free(&session->tls_wrap_reneg);
 
@@ -1091,7 +1074,7 @@
         /* we don't need clear=true for this call since
          * the structs are part of session and get cleared
          * as part of session */
-        key_state_free(&session->key[i], false, to_link);
+        key_state_free(&session->key[i], false);
     }
 
     free(session->common_name);
@@ -1110,16 +1093,14 @@
 
 
 static void
-move_session(struct tls_multi *multi, int dest, int src, bool reinit_src,
-             struct buffer *to_link)
+move_session(struct tls_multi *multi, int dest, int src, bool reinit_src)
 {
-    check_session_buf_not_used(to_link, &multi->session[dest]);
     msg(D_TLS_DEBUG_LOW, "TLS: move_session: dest=%s src=%s reinit_src=%d",
         session_index_name(dest), session_index_name(src), reinit_src);
     ASSERT(src != dest);
     ASSERT(src >= 0 && src < TM_SIZE);
     ASSERT(dest >= 0 && dest < TM_SIZE);
-    tls_session_free(&multi->session[dest], false, to_link);
+    tls_session_free(&multi->session[dest], false);
     multi->session[dest] = multi->session[src];
 
     if (reinit_src)
@@ -1135,9 +1116,9 @@
 }
 
 static void
-reset_session(struct tls_multi *multi, struct tls_session *session, struct buffer *to_link)
+reset_session(struct tls_multi *multi, struct tls_session *session)
 {
-    tls_session_free(session, false, to_link);
+    tls_session_free(session, false);
     tls_session_init(multi, session);
 }
 
@@ -1211,6 +1192,8 @@
 tls_multi_init_finalize(struct tls_multi *multi, int tls_mtu)
 {
     tls_init_control_channel_frame_parameters(&multi->opt.frame, tls_mtu);
+    multi->to_link_buf = alloc_buf((size_t)BUF_SIZE(&multi->opt.frame));
+
     /* initialize the active and untrusted sessions */
 
     tls_session_init(multi, &multi->session[TM_ACTIVE]);
@@ -1303,9 +1286,11 @@
 
     for (int i = 0; i < TM_SIZE; ++i)
     {
-        tls_session_free(&multi->session[i], false, NULL);
+        tls_session_free(&multi->session[i], false);
     }
 
+    free_buf(&multi->to_link_buf);
+
     if (clear)
     {
         secure_memzero(multi, sizeof(*multi));
@@ -1836,13 +1821,13 @@
  * active key.
  */
 static void
-key_state_soft_reset(struct tls_session *session, struct buffer *to_link)
+key_state_soft_reset(struct tls_session *session)
 {
     struct key_state *ks = &session->key[KS_PRIMARY];        /* primary key */
     struct key_state *ks_lame = &session->key[KS_LAME_DUCK]; /* retiring key */
 
     ks->must_die = now + session->opt->transition_window;    /* remaining lifetime of old key */
-    key_state_free(ks_lame, false, to_link);
+    key_state_free(ks_lame, false);
     *ks_lame = *ks;
 
     key_state_init(session, ks);
@@ -1853,7 +1838,7 @@
 void
 tls_session_soft_reset(struct tls_multi *tls_multi)
 {
-    key_state_soft_reset(&tls_multi->session[TM_ACTIVE], NULL);
+    key_state_soft_reset(&tls_multi->session[TM_ACTIVE]);
 }
 
 /*
@@ -2936,18 +2921,15 @@
 
         const struct buffer *buf = reliable_send(ks->send_reliable, &opcode);
         ASSERT(buf);
-        struct buffer b = *buf;
         INCR_SENT;
 
-        write_control_auth(session, ks, &b, to_link_addr, opcode, CONTROL_SEND_ACK_MAX, true);
-        *to_link = b;
+        write_control_auth(session, ks, buf, &multi->to_link_buf, to_link_addr, opcode,
+                           CONTROL_SEND_ACK_MAX, true);
+        *to_link = multi->to_link_buf;
         dmsg(D_TLS_DEBUG, "Reliable -> TCP/UDP");
 
-        /* This changed the state of the outgoing buffer. In order to avoid
-         * running this function again/further and invalidating the key_state
-         * buffer and accessing the buffer that is now in to_link after it being
-         * freed for a potential error, we shortcircuit exiting of the outer
-         * process here. */
+        /* This changed the state of the outgoing buffer. Stop this
+         * processing pass so that the event loop can send the packet. */
         return false;
     }
 
@@ -3187,13 +3169,13 @@
             session->opt->aead_usage_limit,
             ks->crypto_options.key_ctx_bi.decrypt.plaintext_blocks + ks->n_packets,
             session->opt->aead_usage_limit);
-        key_state_soft_reset(session, to_link);
+        key_state_soft_reset(session);
     }
 
     /* Kill lame duck key transition_window seconds after primary key negotiation */
     if (lame_duck_must_die(session, wakeup))
     {
-        key_state_free(ks_lame, true, to_link);
+        key_state_free(ks_lame, true);
         msg(D_TLS_DEBUG_LOW, "TLS: tls_process: killed expiring key");
     }
 
@@ -3242,8 +3224,9 @@
         {
             struct buffer buf = ks->ack_write_buf;
             ASSERT(buf_init(&buf, multi->opt.frame.buf.headroom));
-            write_control_auth(session, ks, &buf, to_link_addr, P_ACK_V1, RELIABLE_ACK_SIZE, false);
-            *to_link = buf;
+            write_control_auth(session, ks, &buf, &multi->to_link_buf, to_link_addr, P_ACK_V1,
+                               RELIABLE_ACK_SIZE, false);
+            *to_link = multi->to_link_buf;
             dmsg(D_TLS_DEBUG, "Dedicated ACK -> TCP/UDP");
         }
     }
@@ -3286,98 +3269,6 @@
     return false;
 }
 
-static void
-check_keystate_buf_not_used(struct buffer *to_link, const struct key_state *ks)
-{
-    if (ks->state == S_UNDEF || !to_link || !to_link->data)
-    {
-        return;
-    }
-
-    const uint8_t *dataptr = to_link->data;
-
-    /* we don't expect send_reliable to be NULL when state is
-     * not S_UNDEF, but people have reported crashes nonetheless,
-     * therefore we better catch this event, report and exit.
-     */
-    if (!ks->send_reliable)
-    {
-        msg(M_FATAL,
-            "ERROR: ks.send_reliable (key-id %d), is NULL "
-            "while key state is %s. Exiting.",
-            ks->key_id, state_name(ks->state));
-    }
-
-    for (int j = 0; j < ks->send_reliable->size; j++)
-    {
-        if (ks->send_reliable->array[j].buf.data == dataptr)
-        {
-            msg(M_INFO,
-                "Warning buffer of freed TLS session is still in"
-                " use (key-id %d, ks.send_reliable->array[%d])",
-                ks->key_id, j);
-
-            goto used;
-        }
-    }
-
-    if (ks->ack_write_buf.data == dataptr)
-    {
-        msg(M_INFO, "Warning buffer of freed TLS session is still in use "
-                    "(ks.ack_write_buf, key-id %d)",
-            ks->key_id);
-
-        goto used;
-    }
-    return;
-
-used:
-    to_link->len = 0;
-    to_link->data = 0;
-}
-
-/**
- * This is a safe guard function to double check that a buffer from a session is
- * not used in a session to avoid a use after free.
- *
- * @param to_link
- * @param session
- */
-static void
-check_session_buf_not_used(struct buffer *to_link, struct tls_session *session)
-{
-    if (!to_link || !to_link->data)
-    {
-        return;
-    }
-    const uint8_t *dataptr = to_link->data;
-
-    /* Checks buffers in tls_wrap */
-    if (session->tls_wrap.work.data == dataptr)
-    {
-        msg(M_INFO, "Warning buffer of freed TLS session is "
-                    "still in use (tls_wrap.work.data)");
-        goto used;
-    }
-    if (session->tls_wrap_reneg.work.data == dataptr)
-    {
-        msg(M_INFO, "Warning buffer of freed TLS session is "
-                    "still in use (tls_wrap_reneg.work.data)");
-        goto used;
-    }
-
-    for (int i = 0; i < KS_SIZE; i++)
-    {
-        const struct key_state *ks = &session->key[i];
-        check_keystate_buf_not_used(to_link, ks);
-    }
-    return;
-
-used:
-    to_link->len = 0;
-    to_link->data = 0;
-    /* for debugging, you can add an ASSERT(0); here to trigger an abort */
-}
 /*
  * Called by the top-level event loop.
  *
@@ -3466,11 +3357,11 @@
                 if (i == TM_ACTIVE && ks_lame->state >= S_GENERATED_KEYS
                     && !multi->opt.single_session)
                 {
-                    move_session(multi, TM_LAME_DUCK, TM_ACTIVE, true, to_link);
+                    move_session(multi, TM_LAME_DUCK, TM_ACTIVE, true);
                 }
                 else
                 {
-                    reset_session(multi, session, to_link);
+                    reset_session(multi, session);
                 }
             }
         }
@@ -3532,7 +3423,7 @@
      */
     if (lame_duck_must_die(&multi->session[TM_LAME_DUCK], wakeup))
     {
-        tls_session_free(&multi->session[TM_LAME_DUCK], true, to_link);
+        tls_session_free(&multi->session[TM_LAME_DUCK], true);
         msg(D_TLS_DEBUG_LOW, "TLS: tls_multi_process: killed expiring key");
     }
 
@@ -3547,7 +3438,7 @@
      */
     if (TLS_AUTHENTICATED(multi, &multi->session[TM_INITIAL].key[KS_PRIMARY]))
     {
-        move_session(multi, TM_ACTIVE, TM_INITIAL, true, to_link);
+        move_session(multi, TM_ACTIVE, TM_INITIAL, true);
         tas = tls_authentication_status(multi);
         msg(D_TLS_DEBUG_LOW,
             "TLS: tls_multi_process: initial untrusted "
@@ -4043,7 +3934,7 @@
                 goto done;
             }
 
-            key_state_soft_reset(session, NULL);
+            key_state_soft_reset(session);
 
             dmsg(D_TLS_DEBUG, "TLS: received P_CONTROL_SOFT_RESET_V1 s=%d sid=%s", i,
                  session_id_print(&sid, &gc));
diff --git a/src/openvpn/ssl_common.h b/src/openvpn/ssl_common.h
index fe333a3..3736cc2 100644
--- a/src/openvpn/ssl_common.h
+++ b/src/openvpn/ssl_common.h
@@ -634,6 +634,13 @@
      */
     struct link_socket_actual to_link_addr;
 
+    /**
+     * This typically holds outgoing packets from session or key state to
+     * avoid lifecycle issues when these are freed or moved before the
+     * packet is written to the link.
+     */
+    struct buffer to_link_buf;
+
     int n_sessions; /**< Number of sessions negotiated thus
                      *   far. */
     enum multi_status multi_state;
diff --git a/src/openvpn/ssl_pkt.c b/src/openvpn/ssl_pkt.c
index 80e365e..2949b2e 100644
--- a/src/openvpn/ssl_pkt.c
+++ b/src/openvpn/ssl_pkt.c
@@ -169,10 +169,14 @@
 }
 
 void
-write_control_auth(struct tls_session *session, struct key_state *ks, struct buffer *buf,
-                   struct link_socket_actual **to_link_addr, int opcode, int max_ack,
-                   bool prepend_ack)
+write_control_auth(struct tls_session *session, struct key_state *ks, const struct buffer *payload,
+                   struct buffer *out, struct link_socket_actual **to_link_addr, int opcode,
+                   int max_ack, bool prepend_ack)
 {
+    /* Work on a copy so that tls_wrap_control can point it at another
+     * buffer without modifying the caller's buffer */
+    struct buffer buf = *payload;
+
     ASSERT(ks->key_id >= 0 && ks->key_id <= P_KEY_ID_MASK);
     /* this writes the message id and ACK array, which only these opcodes have */
     ASSERT(opcode_is_reliable_control(opcode));
@@ -188,14 +192,20 @@
     }
 
     ASSERT(link_socket_actual_defined(&ks->remote_addr));
-    ASSERT(reliable_ack_write(ks->rec_ack, ks->lru_acks, buf, &ks->session_id_remote, max_ack,
+    ASSERT(reliable_ack_write(ks->rec_ack, ks->lru_acks, &buf, &ks->session_id_remote, max_ack,
                               prepend_ack));
 
     msg(D_TLS_DEBUG, "%s(): %s", __func__, packet_opcode_name(opcode));
 
-    tls_wrap_control(tls_session_get_tls_wrap(session, ks->key_id), header, buf,
+    tls_wrap_control(tls_session_get_tls_wrap(session, ks->key_id), header, &buf,
                      &session->session_id);
 
+    /* buf points to memory owned by ks or session (the payload
+     * buffer or the tls_wrap work buffer).  Either can be freed before
+     * the packet is written to the link, so copy the packet to out. */
+    ASSERT(buf_init(out, buf.offset));
+    ASSERT(buf_copy(out, &buf));
+
     *to_link_addr = &ks->remote_addr;
 }
 
diff --git a/src/openvpn/ssl_pkt.h b/src/openvpn/ssl_pkt.h
index d5973691..4390b3f 100644
--- a/src/openvpn/ssl_pkt.h
+++ b/src/openvpn/ssl_pkt.h
@@ -227,10 +227,29 @@
 bool check_session_hmac_and_pkt_id(struct tls_pre_decrypt_state *state, const struct openvpn_sockaddr *from,
                                    const uint8_t *key, int handwindow, bool pkt_is_ack);
 
-/*
- * Write a control channel authentication record.
+/**
+ * Write a control channel packet: add the ACKs, the opcode and session id
+ * header and the tls-auth/tls-crypt wrapping to \c payload.
+ *
+ * @param session           the TLS session the packet belongs to
+ * @param ks                the key state the packet belongs to
+ * @param payload           the packet payload. Its data is left
+ *                          unchanged, but the space around it in its
+ *                          buffer is used to build the packet.
+ * @param out               buffer the finished packet is written to, at
+ *                          the offset it was built at. It must be owned
+ *                          by the caller, not share memory with \c payload
+ *                          or the tls_wrap work buffers, and have room for
+ *                          the packet at that offset (a buffer of
+ *                          BUF_SIZE() of the session's frame does).
+ * @param to_link_addr      set to the address the packet is sent to
+ * @param opcode            opcode of the packet
+ * @param max_ack           maximum number of ACKs to add
+ * @param prepend_ack       add the ACKs in front of the payload instead
+ *                          of writing them into it
  */
-void write_control_auth(struct tls_session *session, struct key_state *ks, struct buffer *buf,
+void write_control_auth(struct tls_session *session, struct key_state *ks,
+                        const struct buffer *payload, struct buffer *out,
                         struct link_socket_actual **to_link_addr, int opcode, int max_ack,
                         bool prepend_ack);
 
diff --git a/tests/unit_tests/openvpn/test_pkt.c b/tests/unit_tests/openvpn/test_pkt.c
index cfb3a3b..c139618 100644
--- a/tests/unit_tests/openvpn/test_pkt.c
+++ b/tests/unit_tests/openvpn/test_pkt.c
@@ -898,6 +898,108 @@
     free_tas(&tas_server);
 }
 
+/* write_control_auth() writes the finished packet to the out buffer of the
+ * caller, so the packet stays valid when the buffers of the session and key
+ * state are reused or freed before it is sent. */
+static void
+check_write_control_auth_out_buf(struct tls_wrap_ctx *wrap, struct tls_wrap_ctx *peer_wrap)
+{
+    struct tls_options opt = { 0 };
+    opt.server = true;
+
+    struct tls_session session = { 0 };
+    session.opt = &opt;
+    session.tls_wrap = *wrap;
+    session.session_id = (struct session_id){ { 1, 2, 3, 4, 5, 6, 7, 8 } };
+
+    struct reliable_ack rec_ack = { .len = 1, .packet_id = { 7 } };
+    struct reliable_ack lru_acks = { 0 };
+    struct key_state ks = { 0 };
+    ks.rec_ack = &rec_ack;
+    ks.lru_acks = &lru_acks;
+    ks.session_id_remote = (struct session_id){ { 8, 7, 6, 5, 4, 3, 2, 1 } };
+    ks.remote_addr.dest.addr.sa.sa_family = AF_INET;
+    ks.remote_addr.dest.addr.in4.sin_addr.s_addr = htonl(0x01020304);
+
+    const uint8_t data[] = "control channel payload";
+    struct buffer payload = alloc_buf(1600);
+    struct buffer out = alloc_buf(1600);
+
+    /* a control packet with the ACK in front of its payload, as sent from
+     * the reliability layer, and a dedicated ACK packet */
+    for (int i = 0; i < 2; i++)
+    {
+        const bool dedicated_ack = (i == 1);
+        const size_t len = dedicated_ack ? 0 : sizeof(data);
+
+        assert_true(buf_init(&payload, 200));
+        assert_true(buf_write(&payload, data, len));
+
+        struct link_socket_actual *to_link_addr = NULL;
+        write_control_auth(&session, &ks, &payload, &out, &to_link_addr,
+                           dedicated_ack ? P_ACK_V1 : P_CONTROL_V1, RELIABLE_ACK_SIZE,
+                           !dedicated_ack);
+
+        assert_ptr_equal(to_link_addr, &ks.remote_addr);
+        assert_int_equal(BLEN(&payload), len);
+        assert_memory_equal(BPTR(&payload), data, len);
+        assert_true(BLENZ(&out) > len);
+
+        /* the packet is still intact after the session buffers are overwritten */
+        memset(payload.data, 0x55, (size_t)payload.capacity);
+        if (session.tls_wrap.work.data)
+        {
+            memset(session.tls_wrap.work.data, 0x55, (size_t)session.tls_wrap.work.capacity);
+        }
+
+        struct link_socket_actual from = { 0 };
+        assert_true(read_control_auth(&out, peer_wrap, &from, &opt));
+
+        struct reliable_ack ack;
+        struct session_id sid;
+        assert_true(reliable_ack_parse(&out, &ack, &sid));
+        assert_int_equal(ack.len, 1);
+        assert_int_equal(ack.packet_id[0], 7);
+        assert_memory_equal(&sid, &ks.session_id_remote, SID_SIZE);
+        assert_int_equal(BLEN(&out), len);
+        assert_memory_equal(BPTR(&out), data, len);
+    }
+
+    free_buf(&out);
+    free_buf(&payload);
+}
+
+static void
+test_write_control_auth_out_buf(void **ut_state)
+{
+    now = 0x22446688;
+
+    struct tls_wrap_ctx none = { .mode = TLS_WRAP_NONE };
+    check_write_control_auth_out_buf(&none, &none);
+
+    struct tls_auth_standalone tas_client = init_tas_auth(KEY_DIRECTION_INVERSE);
+    struct tls_auth_standalone tas_server = init_tas_auth(KEY_DIRECTION_NORMAL);
+    packet_id_init(&tas_client.tls_wrap.opt.packet_id, 5, 5, "UNITTEST", 0);
+    packet_id_init(&tas_server.tls_wrap.opt.packet_id, 5, 5, "UNITTEST", 0);
+    reset_packet_id_send(&tas_client.tls_wrap.opt.packet_id.send);
+    check_write_control_auth_out_buf(&tas_client.tls_wrap, &tas_server.tls_wrap);
+    packet_id_free(&tas_client.tls_wrap.opt.packet_id);
+    packet_id_free(&tas_server.tls_wrap.opt.packet_id);
+    free_tas(&tas_client);
+    free_tas(&tas_server);
+
+    tas_client = init_tas_crypt(false);
+    tas_server = init_tas_crypt(true);
+    packet_id_init(&tas_client.tls_wrap.opt.packet_id, 5, 5, "UNITTEST", 0);
+    packet_id_init(&tas_server.tls_wrap.opt.packet_id, 5, 5, "UNITTEST", 0);
+    reset_packet_id_send(&tas_client.tls_wrap.opt.packet_id.send);
+    check_write_control_auth_out_buf(&tas_client.tls_wrap, &tas_server.tls_wrap);
+    packet_id_free(&tas_client.tls_wrap.opt.packet_id);
+    packet_id_free(&tas_server.tls_wrap.opt.packet_id);
+    free_tas(&tas_client);
+    free_tas(&tas_server);
+}
+
 static void
 test_extract_control_message(void **ut_state)
 {
@@ -953,6 +1055,7 @@
         cmocka_unit_test(test_control_v2_standalone_plain),
         cmocka_unit_test(test_control_v2_standalone_tls_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_crypt),
+        cmocka_unit_test(test_write_control_auth_out_buf),
         cmocka_unit_test(test_extract_control_message),
         cmocka_unit_test(test_tlv_write_u16_wire_format),
         cmocka_unit_test(test_tlv_header_roundtrip),


_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
