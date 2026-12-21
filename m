Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BA2606A335
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SGesbb9j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c0SELCV7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aKzeo1Uk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZE86pEPT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l7Gsq1OU1MeqcgOhi3p8nYXFu4HoDCIn/ILxjRbi14c=; b=SGesbb9jOO1QPLo7/xFIo56dH1
	Xuf587HG9MyEkJ9EABmyUOXO5jYkTQoIQw1apjmRzalB8OXhKKUY/fv7v8EbKb0N0ELfRiiLtsaju
	ry+g7oDzbWL97h6EPfdM6DyKEWLbbEo5uBWHRJMTWxQXT+j2X7idjZCqrflPoVWnFMeM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfZxN-000000001n9-0eEk;
	Mon, 21 Dec 2026 09:45:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfZxL-000000001n1-3f0d
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 09:45:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0kKlC/HA4aGjTNUbZpWJm4abc0Wk10P7YjSh4FKwmtQ=; b=c0SELCV7zS6qeMgGLLeS7fnDHk
 DjyUKNmndTNFA85T3L5RHBbWHkoapwQpTAhFkNQGkXiygrzKcBtyAh42nOm0w2VyslHfhBFurtF7Y
 LXJlqakqGyQad4lQ3TpOEme4PTFnuWiKtpxkXRTcMItQiDhCQZSF2U9jYVD9+hvOURy8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0kKlC/HA4aGjTNUbZpWJm4abc0Wk10P7YjSh4FKwmtQ=; b=aKzeo1UkLnFM93875ufdgj+FCY
 NGBHNIURqRZd6kuI9f7yntj8d0+RLzNhsiiDIO7MNkqWY/X3UXM+hTlYAWltygW/q3JHJ0D8A54el
 rdaPE18g1yZFcyUvJniyI7OK8X2M2eF7zAAvBOzfyHZ6zGlULo7Cz8cKRzDa32T9J7B4=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfZxI-000000005BC-2QtJ for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 09:45:23 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so19457065e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 01:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797846314; x=1798451114; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0kKlC/HA4aGjTNUbZpWJm4abc0Wk10P7YjSh4FKwmtQ=;
 b=ZE86pEPTI6/bZkLfezs5AphMfnGGtD5gsGK9QUz8n8rMQGIpa/KwTpo+4sWKDICrSb
 xqhQiUpLLAiawIIIh9ma8q1mJQitHdjSv9RHM7A+cHo2/wp9Lk7IEJgS2wYqcaQ2gnBL
 3sTAtxhXzGXhZo218XxPGbmyoGU6GA5xMqfgT55/LhmorLP0MuJCA0kBnIL7RyA9Yu94
 Y0BRs10yywZl0+Ob4M/smigFQtiibkqEVNW0rC1nnHygPQkvUoqO4TKW2E2QYKNYuhUu
 2NN6Hv9mgy0DVst+OUT4NDvvgHxAEvIKmLBgR6XP/6ZiLuLvKOKmHNDHiLM8fHS7UAUr
 HZ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846314; x=1798451114;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0kKlC/HA4aGjTNUbZpWJm4abc0Wk10P7YjSh4FKwmtQ=;
 b=1VSbDQTGNWFsx7BbG64c0/4DRYLBRsqe7qIOqdMlUhKjYS3Fen9SohJhfX/AmHOV0I
 H4aMfgqXA+GphwSt8Fq8Tx0BhonhGdl4mZDnPr9V6Ej9j11ixYXLXGNLMDwccOKWIP/4
 33+Z1z+TcUVimpy6+OWJkB35e6EgLWE3lglqB8Hs7J/IVkFmlbnIJLq04Sgst7ANJDRT
 DzGDy35moS9Ju3MYrLzaR4R6LXAY5QYqjLO+kEIT+CujzIcSZZ5b4yCywrRA+2YHs8ol
 GIexgTkBXpZ+7ro/8r/ut7+dBlb56QDFkfHtdWJYAIb6yjhjKHquL0nhB/QUlIWxQKa3
 UAQA==
X-Forwarded-Encrypted: i=1;
 AL+hErGPJ2dGdMK6AVmU0/pAqA8u/gaX3P2ndh5uf4GuiHG6EjOlQPvqisljx8YAnATFnf2u/DP0kUDMuslgUUuv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEM1a7Op/fXJNRcPRN348RI7Wjr5+Hyw+yAK9wl3MFMNQgATntf
 TffaufTxiP/t4V+BpSDjtOGFSb1Opy9NCuQlHJ1PkNZX97DKLHlwgiyWmM6MX6C+XxehK/rMvLU
 xkv7ZwOozj60PPDkvxITIDwrXXpaaLY5xkqdU2UPQuy+aA5dkl1CRfjl8bHm12bTtCJCf
X-Gm-Gg: AZFdTZde4Klng7SlPioJ2dcnlwBNsBp+PZNG1vLdaqasNkKtcTEGex1gO582Q3IQ420
 tszauLsZrIVnpVb6AoXipshjPYgBS1a4hLlCSvQ+yTdMZw9ugHcUDiHUM6phpGJRB8pfgduczs8
 E72ZpWXFZtalDYOYi2rSDj17uBEL89+8AyfCCFR0iDtTmClPWnCADkYKifaeOWK/dKTE4Ij7xaU
 Ev8WzX8Q0BLfrQM9+Q8Q0N3OkF5wivaO+8BmIZ0p27D8R/2kJOqYWj3c2mpav9NIV9VFF6ofIc/
 u2H0O9c/u+S7uY5dnWnLSS4yu12jsJyYoQgsSVvSqoN+ccmfsGPI1aQyxRydnbGEyQ0nzlH22qI
 UWx8w2tYc1D8T/3Snu0/OxBZJCNJvB+01wX7RUtNdo0KCnIAwpEnD+mRYfeoehLEWkN/XzMBh+o
 Y9jDh5pP/3ve2mFcWndrFRW9bgJFsl89evwm5k5glJx0jcwaWcY8zPa6I91jusB3e/9OwRqxGJx
 eBEQsVMFpAluYvHNvJS7xsz+QqEjI0YLUY4IWBuFKYEDsJi0L752aCVNbQUDy6mv9sT+m6WbbYU
 93++vGJH3RqvnqlgJi/KzL58I2QBjIrVewSUVTRHaICEWpXBJKTTC6SVZ/NuOTX/Y4X0rnqJ/HV
 hvNkE3dPcX97rIdU9YxfPLbmuokjvcdrHsPotx+8v5CDI83tHWRpILsMee2enCgC39SyPToYFMn
 39t8A/ahSOMIODghOw/xno9z/+B9zP0eK+qdbhLvMYTLif1pUNlOjZs2ui20w=
X-Received: by 2002:a05:600c:8b56:b0:4bd:8d60:42e7 with SMTP id
 5b1f17b1804b1-4bdb257a843mr106471415e9.10.1797846313295; 
 Mon, 21 Dec 2026 01:45:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a8f0sm152271835e9.12.2026.12.21.01.45.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:45:12 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 09:45:12 +0000
To: Alejandro <alepacheco99@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
X-Gerrit-Change-Number: 2002
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2002?usp=email>
X-Gerrit-Commit: b9612ed53cc11485279db31f9e9a67ba5d892b1e
In-Reply-To: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
References: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkyMjU0MDY4MDAwLkkzNzljMzZlMTU1NzE3OGQyMmQzZWUyN2NkNmVkNTFiNWMzYTJlNzkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3bcb61a186ce9623c7e04efc44e28b87cdc6defc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xfZxI-000000005BC-2QtJ
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Keep the outgoing
 control packet in a buffer owned by tls_multi
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, alepacheco99@gmail.com,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com, steffan@karger.me, lstipakov@gmail.com,
 antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8368810178195148343=="
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8368810178195148343==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="i4aC2xe0B1k="; charset=UTF-8

--i4aC2xe0B1k=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2002?usp=3Demail )

Change subject: Keep the outgoing control p=
acket in a buffer owned by tls_multi
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

Keep the outgoing control packet in a buffer owne=
d by tls_multi

tls_multi_process() returns the outgoing control packet in =
to_link=2E
Until now to_link pointed into memory owned by a session or key =
state:
the reliable send buffer, ks->ack_write_buf, or the tls_wrap or
tls_=
wrap_reneg work buffer=2E  When that session or key state was freed
or rese=
t before the packet was written to the link, to_link was left
pointing to f=
reed memory=2E  This caused CVE-2023-46850, CVE-2026-40215,
CVE-2026-12996,=
 CVE-2026-13117 and CVE-2026-84471=2E

The fixes so far added check_session=
_buf_not_used() and
check_keystate_buf_not_used(), which compare to_link ag=
ainst a list of
the buffers of a session or key state before it is freed an=
d drop the
packet on a match=2E  This only works as long as the list names =
every
buffer a packet can end up in and every caller that frees a session o=
r
key state passes to_link down: key_state_soft_reset() is called without
i=
t from tls_pre_decrypt() and tls_session_soft_reset()=2E

Fix the ownership=
 instead=2E  write_control_auth() now copies the
finished packet into a buf=
fer the caller owns, and tls_multi_process()
returns it in multi->to_link_b=
uf, which lives as long as the tls_multi,
like multi->to_link_addr already =
does for the address=2E  Freeing or
moving sessions and key states no longe=
r affects a pending packet, so
the checks and the to_link parameters of key=
_state_free(),
tls_session_free(), move_session(), reset_session() and
key_=
state_soft_reset() are removed=2E  A packet that is pending when its
sessio=
n is freed is now sent instead of dropped; the peer handles it
like any lat=
e packet of that session=2E

The copy costs one memcpy of a control channel=
 packet=2E  The new unit
test checks that the packet written by write_contr=
ol_auth() stays
intact and valid after the buffers it was built from are ov=
erwritten,
with no wrapping, tls-auth and tls-crypt=2E

Change-Id: I379c36e=
1557178d22d3ee27cd6ed51b5c3a2e793
Signed-off-by: Alejandro Pacheco <alepach=
eco99@gmail=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
002
Message-Id: <20261220094055=2E7017-1-gert@greenie=2Emuc=2Ede>
URL: http=
s://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg428=
20=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/o=
penvpn/ssl=2Ec
M src/openvpn/ssl_common=2Eh
M src/openvpn/ssl_pkt=2Ec
M src=
/openvpn/ssl_pkt=2Eh
M tests/unit_tests/openvpn/test_pkt=2Ec
5 files change=
d, 177 insertions(+), 147 deletions(-)




diff --git a/src/openvpn/ssl=2Ec=
 b/src/openvpn/ssl=2Ec
index 527d056=2E=2E86543e8 100644
--- a/src/openvpn/=
ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@@ -98,14 +98,6 @@
 
 #endif /* ifdef MEA=
SURE_TLS_HANDSHAKE_STATS */
 
-/* forward decleration since tls_process nee=
ds this function prototype */
-static void
-check_session_buf_not_used(stru=
ct buffer *to_link, struct tls_session *session);
-
-static void
-check_key=
state_buf_not_used(struct buffer *to_link, const struct key_state *ks);
-
-=

 /**
  * Limit the reneg_bytes value when using a small-block (<128 bytes)=
 cipher=2E
  *
@@ -918,15 +910,10 @@
  *                       cleaned up=
=2E
  * @param clear        - Whether the memory allocated for the \a ks ob=
ject
  *                       should be overwritten with 0s=2E
- *
- * @pa=
ram to_link      - if not NULL, check that the buffer does not contain
- * =
                      any pointer to one of the internal structs of ks
  */=

 static void
-key_state_free(struct key_state *ks, bool clear, struct buff=
er *to_link)
+key_state_free(struct key_state *ks, bool clear)
 {
-    chec=
k_keystate_buf_not_used(to_link, ks);
-
     ks->state =3D S_UNDEF;
 
     =
key_state_ssl_free(&ks->ks_ssl);
@@ -1075,14 +1062,10 @@
  *               =
        object should be overwritten with 0s=2E This
  *                   =
    implicitly sets many states to 0/false,
  *                       e=2Eg=
=2E the validity of the keys in the structure
- * @param to_link      - if =
not NULL, check that the buffer does not contain
- *                       =
any pointer to one of the internal structs of ks
- *
  */
 static void
-tls=
_session_free(struct tls_session *session, bool clear, struct buffer *to_li=
nk)
+tls_session_free(struct tls_session *session, bool clear)
 {
-    chec=
k_session_buf_not_used(to_link, session);
     tls_wrap_free(&session->tls_=
wrap);
     tls_wrap_free(&session->tls_wrap_reneg);
 
@@ -1091,7 +1074,7 @=
@
         /* we don't need clear=3Dtrue for this call since
          * th=
e structs are part of session and get cleared
          * as part of sessio=
n */
-        key_state_free(&session->key[i], false, to_link);
+        ke=
y_state_free(&session->key[i], false);
     }
 
     free(session->common_n=
ame);
@@ -1110,16 +1093,14 @@
 
 
 static void
-move_session(struct tls_mul=
ti *multi, int dest, int src, bool reinit_src,
-             struct buffer =
*to_link)
+move_session(struct tls_multi *multi, int dest, int src, bool re=
init_src)
 {
-    check_session_buf_not_used(to_link, &multi->session[dest]=
);
     msg(D_TLS_DEBUG_LOW, "TLS: move_session: dest=3D%s src=3D%s reinit_=
src=3D%d",
         session_index_name(dest), session_index_name(src), rein=
it_src);
     ASSERT(src !=3D dest);
     ASSERT(src >=3D 0 && src < TM_SIZ=
E);
     ASSERT(dest >=3D 0 && dest < TM_SIZE);
-    tls_session_free(&mult=
i->session[dest], false, to_link);
+    tls_session_free(&multi->session[de=
st], false);
     multi->session[dest] =3D multi->session[src];
 
     if (=
reinit_src)
@@ -1135,9 +1116,9 @@
 }
 
 static void
-reset_session(struct t=
ls_multi *multi, struct tls_session *session, struct buffer *to_link)
+rese=
t_session(struct tls_multi *multi, struct tls_session *session)
 {
-    tls=
_session_free(session, false, to_link);
+    tls_session_free(session, fals=
e);
     tls_session_init(multi, session);
 }
 
@@ -1211,6 +1192,8 @@
 tls_=
multi_init_finalize(struct tls_multi *multi, int tls_mtu)
 {
     tls_init_=
control_channel_frame_parameters(&multi->opt=2Eframe, tls_mtu);
+    multi-=
>to_link_buf =3D alloc_buf((size_t)BUF_SIZE(&multi->opt=2Eframe));
+
     /=
* initialize the active and untrusted sessions */
 
     tls_session_init(m=
ulti, &multi->session[TM_ACTIVE]);
@@ -1303,9 +1286,11 @@
 
     for (int i=
 =3D 0; i < TM_SIZE; ++i)
     {
-        tls_session_free(&multi->session[=
i], false, NULL);
+        tls_session_free(&multi->session[i], false);
   =
  }
 
+    free_buf(&multi->to_link_buf);
+
     if (clear)
     {
        =
 secure_memzero(multi, sizeof(*multi));
@@ -1836,13 +1821,13 @@
  * active =
key=2E
  */
 static void
-key_state_soft_reset(struct tls_session *session,=
 struct buffer *to_link)
+key_state_soft_reset(struct tls_session *session)=

 {
     struct key_state *ks =3D &session->key[KS_PRIMARY];        /* prim=
ary key */
     struct key_state *ks_lame =3D &session->key[KS_LAME_DUCK]; =
/* retiring key */
 
     ks->must_die =3D now + session->opt->transition_w=
indow;    /* remaining lifetime of old key */
-    key_state_free(ks_lame, =
false, to_link);
+    key_state_free(ks_lame, false);
     *ks_lame =3D *ks=
;
 
     key_state_init(session, ks);
@@ -1853,7 +1838,7 @@
 void
 tls_sess=
ion_soft_reset(struct tls_multi *tls_multi)
 {
-    key_state_soft_reset(&t=
ls_multi->session[TM_ACTIVE], NULL);
+    key_state_soft_reset(&tls_multi->=
session[TM_ACTIVE]);
 }
 
 /*
@@ -2947,18 +2932,15 @@
 
         const stru=
ct buffer *buf =3D reliable_send(ks->send_reliable, &opcode);
         ASSE=
RT(buf);
-        struct buffer b =3D *buf;
         INCR_SENT;
 
-        =
write_control_auth(session, ks, &b, to_link_addr, opcode, CONTROL_SEND_ACK_=
MAX, true);
-        *to_link =3D b;
+        write_control_auth(session, k=
s, buf, &multi->to_link_buf, to_link_addr, opcode,
+                       =
    CONTROL_SEND_ACK_MAX, true);
+        *to_link =3D multi->to_link_buf;
=
         dmsg(D_TLS_DEBUG, "Reliable -> TCP/UDP");
 
-        /* This chang=
ed the state of the outgoing buffer=2E In order to avoid
-         * runnin=
g this function again/further and invalidating the key_state
-         * bu=
ffer and accessing the buffer that is now in to_link after it being
-      =
   * freed for a potential error, we shortcircuit exiting of the outer
-   =
      * process here=2E */
+        /* This changed the state of the outgoi=
ng buffer=2E Stop this
+         * processing pass so that the event loop c=
an send the packet=2E */
         return false;
     }
 
@@ -3198,13 +3180,=
13 @@
             session->opt->aead_usage_limit,
             ks->crypto_=
options=2Ekey_ctx_bi=2Edecrypt=2Eplaintext_blocks + ks->n_packets,
        =
     session->opt->aead_usage_limit);
-        key_state_soft_reset(session=
, to_link);
+        key_state_soft_reset(session);
     }
 
     /* Kill l=
ame duck key transition_window seconds after primary key negotiation */
   =
  if (lame_duck_must_die(session, wakeup))
     {
-        key_state_free(k=
s_lame, true, to_link);
+        key_state_free(ks_lame, true);
         ms=
g(D_TLS_DEBUG_LOW, "TLS: tls_process: killed expiring key");
     }
 
@@ -3=
253,8 +3235,9 @@
         {
             struct buffer buf =3D ks->ack_writ=
e_buf;
             ASSERT(buf_init(&buf, multi->opt=2Eframe=2Ebuf=2Eheadro=
om));
-            write_control_auth(session, ks, &buf, to_link_addr, P_AC=
K_V1, RELIABLE_ACK_SIZE, false);
-            *to_link =3D buf;
+          =
  write_control_auth(session, ks, &buf, &multi->to_link_buf, to_link_addr, =
P_ACK_V1,
+                               RELIABLE_ACK_SIZE, false);
+     =
       *to_link =3D multi->to_link_buf;
             dmsg(D_TLS_DEBUG, "Ded=
icated ACK -> TCP/UDP");
         }
     }
@@ -3297,98 +3280,6 @@
     retu=
rn false;
 }
 
-static void
-check_keystate_buf_not_used(struct buffer *to_=
link, const struct key_state *ks)
-{
-    if (ks->state =3D=3D S_UNDEF || !=
to_link || !to_link->data)
-    {
-        return;
-    }
-
-    const uint=
8_t *dataptr =3D to_link->data;
-
-    /* we don't expect send_reliable to =
be NULL when state is
-     * not S_UNDEF, but people have reported crashes=
 nonetheless,
-     * therefore we better catch this event, report and exit=
=2E
-     */
-    if (!ks->send_reliable)
-    {
-        msg(M_FATAL,
-   =
         "ERROR: ks=2Esend_reliable (key-id %d), is NULL "
-            "wh=
ile key state is %s=2E Exiting=2E",
-            ks->key_id, state_name(ks-=
>state));
-    }
-
-    for (int j =3D 0; j < ks->send_reliable->size; j++)=

-    {
-        if (ks->send_reliable->array[j]=2Ebuf=2Edata =3D=3D datapt=
r)
-        {
-            msg(M_INFO,
-                "Warning buffer of =
freed TLS session is still in"
-                " use (key-id %d, ks=2Esend=
_reliable->array[%d])",
-                ks->key_id, j);
-
-            got=
o used;
-        }
-    }
-
-    if (ks->ack_write_buf=2Edata =3D=3D datapt=
r)
-    {
-        msg(M_INFO, "Warning buffer of freed TLS session is stil=
l in use "
-                    "(ks=2Eack_write_buf, key-id %d)",
-       =
     ks->key_id);
-
-        goto used;
-    }
-    return;
-
-used:
-    t=
o_link->len =3D 0;
-    to_link->data =3D 0;
-}
-
-/**
- * This is a safe g=
uard function to double check that a buffer from a session is
- * not used =
in a session to avoid a use after free=2E
- *
- * @param to_link
- * @param=
 session
- */
-static void
-check_session_buf_not_used(struct buffer *to_li=
nk, struct tls_session *session)
-{
-    if (!to_link || !to_link->data)
- =
   {
-        return;
-    }
-    const uint8_t *dataptr =3D to_link->data;=

-
-    /* Checks buffers in tls_wrap */
-    if (session->tls_wrap=2Ework=
=2Edata =3D=3D dataptr)
-    {
-        msg(M_INFO, "Warning buffer of free=
d TLS session is "
-                    "still in use (tls_wrap=2Ework=2Eda=
ta)");
-        goto used;
-    }
-    if (session->tls_wrap_reneg=2Ework=
=2Edata =3D=3D dataptr)
-    {
-        msg(M_INFO, "Warning buffer of free=
d TLS session is "
-                    "still in use (tls_wrap_reneg=2Ewor=
k=2Edata)");
-        goto used;
-    }
-
-    for (int i =3D 0; i < KS_SIZ=
E; i++)
-    {
-        const struct key_state *ks =3D &session->key[i];
- =
       check_keystate_buf_not_used(to_link, ks);
-    }
-    return;
-
-use=
d:
-    to_link->len =3D 0;
-    to_link->data =3D 0;
-    /* for debugging=
, you can add an ASSERT(0); here to trigger an abort */
-}
 /*
  * Called b=
y the top-level event loop=2E
  *
@@ -3477,11 +3368,11 @@
                 =
if (i =3D=3D TM_ACTIVE && ks_lame->state >=3D S_GENERATED_KEYS
            =
         && !multi->opt=2Esingle_session)
                 {
-             =
       move_session(multi, TM_LAME_DUCK, TM_ACTIVE, true, to_link);
+      =
              move_session(multi, TM_LAME_DUCK, TM_ACTIVE, true);
         =
        }
                 else
                 {
-                    res=
et_session(multi, session, to_link);
+                    reset_session(mul=
ti, session);
                 }
             }
         }
@@ -3543,7 +3434=
,7 @@
      */
     if (lame_duck_must_die(&multi->session[TM_LAME_DUCK], w=
akeup))
     {
-        tls_session_free(&multi->session[TM_LAME_DUCK], tru=
e, to_link);
+        tls_session_free(&multi->session[TM_LAME_DUCK], true)=
;
         msg(D_TLS_DEBUG_LOW, "TLS: tls_multi_process: killed expiring ke=
y");
     }
 
@@ -3558,7 +3449,7 @@
      */
     if (TLS_AUTHENTICATED(mul=
ti, &multi->session[TM_INITIAL]=2Ekey[KS_PRIMARY]))
     {
-        move_se=
ssion(multi, TM_ACTIVE, TM_INITIAL, true, to_link);
+        move_session(m=
ulti, TM_ACTIVE, TM_INITIAL, true);
         tas =3D tls_authentication_sta=
tus(multi);
         msg(D_TLS_DEBUG_LOW,
             "TLS: tls_multi_proc=
ess: initial untrusted "
@@ -4054,7 +3945,7 @@
                 goto done;
=
             }
 
-            key_state_soft_reset(session, NULL);
+       =
     key_state_soft_reset(session);
 
             dmsg(D_TLS_DEBUG, "TLS: =
received P_CONTROL_SOFT_RESET_V1 s=3D%d sid=3D%s", i,
                  ses=
sion_id_print(&sid, &gc));
diff --git a/src/openvpn/ssl_common=2Eh b/src/op=
envpn/ssl_common=2Eh
index fe333a3=2E=2E3736cc2 100644
--- a/src/openvpn/ss=
l_common=2Eh
+++ b/src/openvpn/ssl_common=2Eh
@@ -634,6 +634,13 @@
      */=

     struct link_socket_actual to_link_addr;
 
+    /**
+     * This typic=
ally holds outgoing packets from session or key state to
+     * avoid life=
cycle issues when these are freed or moved before the
+     * packet is wri=
tten to the link=2E
+     */
+    struct buffer to_link_buf;
+
     int n_s=
essions; /**< Number of sessions negotiated thus
                      *   =
far=2E */
     enum multi_status multi_state;
diff --git a/src/openvpn/ssl_=
pkt=2Ec b/src/openvpn/ssl_pkt=2Ec
index 80e365e=2E=2E2949b2e 100644
--- a/s=
rc/openvpn/ssl_pkt=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -169,10 +169,14 @@
=
 }
 
 void
-write_control_auth(struct tls_session *session, struct key_stat=
e *ks, struct buffer *buf,
-                   struct link_socket_actual **=
to_link_addr, int opcode, int max_ack,
-                   bool prepend_ack=
)
+write_control_auth(struct tls_session *session, struct key_state *ks, co=
nst struct buffer *payload,
+                   struct buffer *out, struct =
link_socket_actual **to_link_addr, int opcode,
+                   int max_=
ack, bool prepend_ack)
 {
+    /* Work on a copy so that tls_wrap_control c=
an point it at another
+     * buffer without modifying the caller's buffer=
 */
+    struct buffer buf =3D *payload;
+
     ASSERT(ks->key_id >=3D 0 &&=
 ks->key_id <=3D P_KEY_ID_MASK);
     /* this writes the message id and ACK=
 array, which only these opcodes have */
     ASSERT(opcode_is_reliable_con=
trol(opcode));
@@ -188,14 +192,20 @@
     }
 
     ASSERT(link_socket_actua=
l_defined(&ks->remote_addr));
-    ASSERT(reliable_ack_write(ks->rec_ack, k=
s->lru_acks, buf, &ks->session_id_remote, max_ack,
+    ASSERT(reliable_ack=
_write(ks->rec_ack, ks->lru_acks, &buf, &ks->session_id_remote, max_ack,
  =
                             prepend_ack));
 
     msg(D_TLS_DEBUG, "%s(): =
%s", __func__, packet_opcode_name(opcode));
 
-    tls_wrap_control(tls_ses=
sion_get_tls_wrap(session, ks->key_id), header, buf,
+    tls_wrap_control(=
tls_session_get_tls_wrap(session, ks->key_id), header, &buf,
              =
        &session->session_id);
 
+    /* buf points to memory owned by ks o=
r session (the payload
+     * buffer or the tls_wrap work buffer)=2E  Eith=
er can be freed before
+     * the packet is written to the link, so copy t=
he packet to out=2E */
+    ASSERT(buf_init(out, buf=2Eoffset));
+    ASSER=
T(buf_copy(out, &buf));
+
     *to_link_addr =3D &ks->remote_addr;
 }
 
dif=
f --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index d5973691=
=2E=2E4390b3f 100644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pk=
t=2Eh
@@ -227,10 +227,29 @@
 bool check_session_hmac_and_pkt_id(struct tls_=
pre_decrypt_state *state, const struct openvpn_sockaddr *from,
            =
                        const uint8_t *key, int handwindow, bool pkt_is_ack=
);
 
-/*
- * Write a control channel authentication record=2E
+/**
+ * Writ=
e a control channel packet: add the ACKs, the opcode and session id
+ * hea=
der and the tls-auth/tls-crypt wrapping to \c payload=2E
+ *
+ * @param ses=
sion           the TLS session the packet belongs to
+ * @param ks         =
       the key state the packet belongs to
+ * @param payload           the=
 packet payload=2E Its data is left
+ *                          unchanged,=
 but the space around it in its
+ *                          buffer is used=
 to build the packet=2E
+ * @param out               buffer the finished pa=
cket is written to, at
+ *                          the offset it was built=
 at=2E It must be owned
+ *                          by the caller, not sha=
re memory with \c payload
+ *                          or the tls_wrap work=
 buffers, and have room for
+ *                          the packet at that=
 offset (a buffer of
+ *                          BUF_SIZE() of the session=
's frame does)=2E
+ * @param to_link_addr      set to the address the packe=
t is sent to
+ * @param opcode            opcode of the packet
+ * @param m=
ax_ack           maximum number of ACKs to add
+ * @param prepend_ack      =
 add the ACKs in front of the payload instead
+ *                          =
of writing them into it
  */
-void write_control_auth(struct tls_session *s=
ession, struct key_state *ks, struct buffer *buf,
+void write_control_auth(=
struct tls_session *session, struct key_state *ks,
+                       =
 const struct buffer *payload, struct buffer *out,
                        =
 struct link_socket_actual **to_link_addr, int opcode, int max_ack,
       =
                  bool prepend_ack);
 
diff --git a/tests/unit_tests/openvp=
n/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index 2d95065=2E=2E9=
b12bdb 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_=
tests/openvpn/test_pkt=2Ec
@@ -898,6 +898,108 @@
     free_tas(&tas_server)=
;
 }
 
+/* write_control_auth() writes the finished packet to the out buffe=
r of the
+ * caller, so the packet stays valid when the buffers of the sess=
ion and key
+ * state are reused or freed before it is sent=2E */
+static v=
oid
+check_write_control_auth_out_buf(struct tls_wrap_ctx *wrap, struct tls=
_wrap_ctx *peer_wrap)
+{
+    struct tls_options opt =3D { 0 };
+    opt=2E=
server =3D true;
+
+    struct tls_session session =3D { 0 };
+    session=
=2Eopt =3D &opt;
+    session=2Etls_wrap =3D *wrap;
+    session=2Esession_=
id =3D (struct session_id){ { 1, 2, 3, 4, 5, 6, 7, 8 } };
+
+    struct rel=
iable_ack rec_ack =3D { =2Elen =3D 1, =2Epacket_id =3D { 7 } };
+    struct=
 reliable_ack lru_acks =3D { 0 };
+    struct key_state ks =3D { 0 };
+    =
ks=2Erec_ack =3D &rec_ack;
+    ks=2Elru_acks =3D &lru_acks;
+    ks=2Esess=
ion_id_remote =3D (struct session_id){ { 8, 7, 6, 5, 4, 3, 2, 1 } };
+    k=
s=2Eremote_addr=2Edest=2Eaddr=2Esa=2Esa_family =3D AF_INET;
+    ks=2Eremot=
e_addr=2Edest=2Eaddr=2Ein4=2Esin_addr=2Es_addr =3D htonl(0x01020304);
+
+  =
  const uint8_t data[] =3D "control channel payload";
+    struct buffer pa=
yload =3D alloc_buf(1600);
+    struct buffer out =3D alloc_buf(1600);
+
+ =
   /* a control packet with the ACK in front of its payload, as sent from
+=
     * the reliability layer, and a dedicated ACK packet */
+    for (int i=
 =3D 0; i < 2; i++)
+    {
+        const bool dedicated_ack =3D (i =3D=3D =
1);
+        const size_t len =3D dedicated_ack ? 0 : sizeof(data);
+
+    =
    assert_true(buf_init(&payload, 200));
+        assert_true(buf_write(&p=
ayload, data, len));
+
+        struct link_socket_actual *to_link_addr =3D=
 NULL;
+        write_control_auth(&session, &ks, &payload, &out, &to_link_=
addr,
+                           dedicated_ack ? P_ACK_V1 : P_CONTROL_V1, =
RELIABLE_ACK_SIZE,
+                           !dedicated_ack);
+
+        =
assert_ptr_equal(to_link_addr, &ks=2Eremote_addr);
+        assert_int_equa=
l(BLEN(&payload), len);
+        assert_memory_equal(BPTR(&payload), data, =
len);
+        assert_true(BLENZ(&out) > len);
+
+        /* the packet is =
still intact after the session buffers are overwritten */
+        memset(p=
ayload=2Edata, 0x55, (size_t)payload=2Ecapacity);
+        if (session=2Etl=
s_wrap=2Ework=2Edata)
+        {
+            memset(session=2Etls_wrap=2Ew=
ork=2Edata, 0x55, (size_t)session=2Etls_wrap=2Ework=2Ecapacity);
+        }=

+
+        struct link_socket_actual from =3D { 0 };
+        assert_true(=
read_control_auth(&out, peer_wrap, &from, &opt));
+
+        struct reliabl=
e_ack ack;
+        struct session_id sid;
+        assert_true(reliable_ac=
k_parse(&out, &ack, &sid));
+        assert_int_equal(ack=2Elen, 1);
+     =
   assert_int_equal(ack=2Epacket_id[0], 7);
+        assert_memory_equal(&s=
id, &ks=2Esession_id_remote, SID_SIZE);
+        assert_int_equal(BLEN(&out=
), len);
+        assert_memory_equal(BPTR(&out), data, len);
+    }
+
+   =
 free_buf(&out);
+    free_buf(&payload);
+}
+
+static void
+test_write_con=
trol_auth_out_buf(void **ut_state)
+{
+    now =3D 0x22446688;
+
+    struc=
t tls_wrap_ctx none =3D { =2Emode =3D TLS_WRAP_NONE };
+    check_write_con=
trol_auth_out_buf(&none, &none);
+
+    struct tls_auth_standalone tas_clie=
nt =3D init_tas_auth(KEY_DIRECTION_INVERSE);
+    struct tls_auth_standalon=
e tas_server =3D init_tas_auth(KEY_DIRECTION_NORMAL);
+    packet_id_init(&=
tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    packet_=
id_init(&tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+  =
  reset_packet_id_send(&tas_client=2Etls_wrap=2Eopt=2Epacket_id=2Esend);
+ =
   check_write_control_auth_out_buf(&tas_client=2Etls_wrap, &tas_server=2Et=
ls_wrap);
+    packet_id_free(&tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+ =
   packet_id_free(&tas_server=2Etls_wrap=2Eopt=2Epacket_id);
+    free_tas(=
&tas_client);
+    free_tas(&tas_server);
+
+    tas_client =3D init_tas_cr=
ypt(false);
+    tas_server =3D init_tas_crypt(true);
+    packet_id_init(&=
tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    packet_=
id_init(&tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+  =
  reset_packet_id_send(&tas_client=2Etls_wrap=2Eopt=2Epacket_id=2Esend);
+ =
   check_write_control_auth_out_buf(&tas_client=2Etls_wrap, &tas_server=2Et=
ls_wrap);
+    packet_id_free(&tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+ =
   packet_id_free(&tas_server=2Etls_wrap=2Eopt=2Epacket_id);
+    free_tas(=
&tas_client);
+    free_tas(&tas_server);
+}
+
 static void
 test_extract_c=
ontrol_message(void **ut_state)
 {
@@ -953,6 +1055,7 @@
         cmocka_uni=
t_test(test_control_v2_standalone_plain),
         cmocka_unit_test(test_co=
ntrol_v2_standalone_tls_auth),
         cmocka_unit_test(test_control_v2_st=
andalone_tls_crypt),
+        cmocka_unit_test(test_write_control_auth_out_=
buf),
         cmocka_unit_test(test_extract_control_message),
         cmo=
cka_unit_test(test_tlv_write_u16_wire_format),
         cmocka_unit_test(te=
st_tlv_header_roundtrip),

-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2002?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
Gerrit-Change-Number: 2002
=
Gerrit-PatchSet: 6
Gerrit-Owner: Alejandro <alepacheco99@gmail=2Ecom>
Gerri=
t-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld =
<frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Steffan Ka=
rger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--i4aC2xe0B1k=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2002?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Keep the outgoing control packet i=
n a buffer owned by tls_multi<br><br>tls_multi_process() returns the outgoi=
ng control packet in to_link=2E<br>Until now to_link pointed into memory ow=
ned by a session or key state:<br>the reliable send buffer, ks-&gt;ack_writ=
e_buf, or the tls_wrap or<br>tls_wrap_reneg work buffer=2E  When that sessi=
on or key state was freed<br>or reset before the packet was written to the =
link, to_link was left<br>pointing to freed memory=2E  This caused CVE-2023=
-46850, CVE-2026-40215,<br>CVE-2026-12996, CVE-2026-13117 and CVE-2026-8447=
1=2E<br><br>The fixes so far added check_session_buf_not_used() and<br>chec=
k_keystate_buf_not_used(), which compare to_link against a list of<br>the b=
uffers of a session or key state before it is freed and drop the<br>packet =
on a match=2E  This only works as long as the list names every<br>buffer a =
packet can end up in and every caller that frees a session or<br>key state =
passes to_link down: key_state_soft_reset() is called without<br>it from tl=
s_pre_decrypt() and tls_session_soft_reset()=2E<br><br>Fix the ownership in=
stead=2E  write_control_auth() now copies the<br>finished packet into a buf=
fer the caller owns, and tls_multi_process()<br>returns it in multi-&gt;to_=
link_buf, which lives as long as the tls_multi,<br>like multi-&gt;to_link_a=
ddr already does for the address=2E  Freeing or<br>moving sessions and key =
states no longer affects a pending packet, so<br>the checks and the to_link=
 parameters of key_state_free(),<br>tls_session_free(), move_session(), res=
et_session() and<br>key_state_soft_reset() are removed=2E  A packet that is=
 pending when its<br>session is freed is now sent instead of dropped; the p=
eer handles it<br>like any late packet of that session=2E<br><br>The copy c=
osts one memcpy of a control channel packet=2E  The new unit<br>test checks=
 that the packet written by write_control_auth() stays<br>intact and valid =
after the buffers it was built from are overwritten,<br>with no wrapping, t=
ls-auth and tls-crypt=2E<br><br>Change-Id: I379c36e1557178d22d3ee27cd6ed51b=
5c3a2e793<br>Signed-off-by: Alejandro Pacheco &lt;alepacheco99@gmail=2Ecom&=
gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002<br>Messa=
ge-Id: &lt;20261220094055=2E7017-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: http=
s://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg428=
20=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br=
>---<br>M src/openvpn/ssl=2Ec<br>M src/openvpn/ssl_common=2Eh<br>M src/open=
vpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/openvpn/=
test_pkt=2Ec<br>5 files changed, 177 insertions(+), 147 deletions(-)<br><br=
></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;"><span>diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br=
><span>index 527d056=2E=2E86543e8 100644</span><br><span>--- a/src/openvpn/=
ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=2Ec</span><br><span>@@ -98,14=
 +98,6 @@</span><br><span> </span><br><span> #endif /* ifdef MEASURE_TLS_HA=
NDSHAKE_STATS */</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-/* forward decleration since tls_process needs this function p=
rototype */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static voi=
d</span><br><span style=3D"color: hsl(0, 100%, 40%);">-check_session_buf_no=
t_used(struct buffer *to_link, struct tls_session *session);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-static void</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-check_keystate_buf_not_used(struct buffer *to_link, const struct ke=
y_state *ks);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /**</span><=
br><span>  * Limit the reneg_bytes value when using a small-block (&lt;128 =
bytes) cipher=2E</span><br><span>  *</span><br><span>@@ -918,15 +910,10 @@<=
/span><br><span>  *                       cleaned up=2E</span><br><span>  *=
 @param clear        - Whether the memory allocated for the \a ks object</s=
pan><br><span>  *                       should be overwritten with 0s=2E</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * @param to_link      - if not NULL, check=
 that the buffer does not contain</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">- *                       any pointer to one of the internal str=
ucts of ks</span><br><span>  */</span><br><span> static void</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-key_state_free(struct key_state *ks,=
 bool clear, struct buffer *to_link)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+key_state_free(struct key_state *ks, bool clear)</span><br=
><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    check_ke=
ystate_buf_not_used(to_link, ks);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span>     ks-&gt;state =3D S_UNDEF;</span><br><span=
> </span><br><span>     key_state_ssl_free(&amp;ks-&gt;ks_ssl);</span><br><=
span>@@ -1075,14 +1062,10 @@</span><br><span>  *                       obje=
ct should be overwritten with 0s=2E This</span><br><span>  *               =
        implicitly sets many states to 0/false,</span><br><span>  *        =
               e=2Eg=2E the validity of the keys in the structure</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">- * @param to_link      - if not=
 NULL, check that the buffer does not contain</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">- *                       any pointer to one of the =
internal structs of ks</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
- *</span><br><span>  */</span><br><span> static void</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-tls_session_free(struct tls_session *sessio=
n, bool clear, struct buffer *to_link)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+tls_session_free(struct tls_session *session, bool clear=
)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   check_session_buf_not_used(to_link, session);</span><br><span>     tls_w=
rap_free(&amp;session-&gt;tls_wrap);</span><br><span>     tls_wrap_free(&am=
p;session-&gt;tls_wrap_reneg);</span><br><span> </span><br><span>@@ -1091,7=
 +1074,7 @@</span><br><span>         /* we don&#39;t need clear=3Dtrue for =
this call since</span><br><span>          * the structs are part of session=
 and get cleared</span><br><span>          * as part of session */</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        key_state_free(&amp;se=
ssion-&gt;key[i], false, to_link);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        key_state_free(&amp;session-&gt;key[i], false);</spa=
n><br><span>     }</span><br><span> </span><br><span>     free(session-&gt;=
common_name);</span><br><span>@@ -1110,16 +1093,14 @@</span><br><span> </sp=
an><br><span> </span><br><span> static void</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-move_session(struct tls_multi *multi, int dest, int s=
rc, bool reinit_src,</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
            struct buffer *to_link)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+move_session(struct tls_multi *multi, int dest, int src, bo=
ol reinit_src)</span><br><span> {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    check_session_buf_not_used(to_link, &amp;multi-&gt;session[=
dest]);</span><br><span>     msg(D_TLS_DEBUG_LOW, &quot;TLS: move_session: =
dest=3D%s src=3D%s reinit_src=3D%d&quot;,</span><br><span>         session_=
index_name(dest), session_index_name(src), reinit_src);</span><br><span>   =
  ASSERT(src !=3D dest);</span><br><span>     ASSERT(src &gt;=3D 0 &amp;&am=
p; src &lt; TM_SIZE);</span><br><span>     ASSERT(dest &gt;=3D 0 &amp;&amp;=
 dest &lt; TM_SIZE);</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
   tls_session_free(&amp;multi-&gt;session[dest], false, to_link);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    tls_session_free(&amp;mu=
lti-&gt;session[dest], false);</span><br><span>     multi-&gt;session[dest]=
 =3D multi-&gt;session[src];</span><br><span> </span><br><span>     if (rei=
nit_src)</span><br><span>@@ -1135,9 +1116,9 @@</span><br><span> }</span><br=
><span> </span><br><span> static void</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-reset_session(struct tls_multi *multi, struct tls_session *=
session, struct buffer *to_link)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+reset_session(struct tls_multi *multi, struct tls_session *ses=
sion)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    tls_session_free(session, false, to_link);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    tls_session_free(session, false);</span><=
br><span>     tls_session_init(multi, session);</span><br><span> }</span><b=
r><span> </span><br><span>@@ -1211,6 +1192,8 @@</span><br><span> tls_multi_=
init_finalize(struct tls_multi *multi, int tls_mtu)</span><br><span> {</spa=
n><br><span>     tls_init_control_channel_frame_parameters(&amp;multi-&gt;o=
pt=2Eframe, tls_mtu);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    multi-&gt;to_link_buf =3D alloc_buf((size_t)BUF_SIZE(&amp;multi-&gt;o=
pt=2Eframe));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span>     /* initialize the active and untrusted sessions */</span><b=
r><span> </span><br><span>     tls_session_init(multi, &amp;multi-&gt;sessi=
on[TM_ACTIVE]);</span><br><span>@@ -1303,9 +1286,11 @@</span><br><span> </s=
pan><br><span>     for (int i =3D 0; i &lt; TM_SIZE; ++i)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        tls_sess=
ion_free(&amp;multi-&gt;session[i], false, NULL);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        tls_session_free(&amp;multi-&gt;sessi=
on[i], false);</span><br><span>     }</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free_buf(&amp;multi-&gt;to_link_buf=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>=
     if (clear)</span><br><span>     {</span><br><span>         secure_memz=
ero(multi, sizeof(*multi));</span><br><span>@@ -1836,13 +1821,13 @@</span><=
br><span>  * active key=2E</span><br><span>  */</span><br><span> static voi=
d</span><br><span style=3D"color: hsl(0, 100%, 40%);">-key_state_soft_reset=
(struct tls_session *session, struct buffer *to_link)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+key_state_soft_reset(struct tls_session *=
session)</span><br><span> {</span><br><span>     struct key_state *ks =3D &=
amp;session-&gt;key[KS_PRIMARY];        /* primary key */</span><br><span> =
    struct key_state *ks_lame =3D &amp;session-&gt;key[KS_LAME_DUCK]; /* re=
tiring key */</span><br><span> </span><br><span>     ks-&gt;must_die =3D no=
w + session-&gt;opt-&gt;transition_window;    /* remaining lifetime of old =
key */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    key_state_f=
ree(ks_lame, false, to_link);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    key_state_free(ks_lame, false);</span><br><span>     *ks_lame=
 =3D *ks;</span><br><span> </span><br><span>     key_state_init(session, ks=
);</span><br><span>@@ -1853,7 +1838,7 @@</span><br><span> void</span><br><s=
pan> tls_session_soft_reset(struct tls_multi *tls_multi)</span><br><span> {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    key_state_soft_re=
set(&amp;tls_multi-&gt;session[TM_ACTIVE], NULL);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    key_state_soft_reset(&amp;tls_multi-&gt;s=
ession[TM_ACTIVE]);</span><br><span> }</span><br><span> </span><br><span> /=
*</span><br><span>@@ -2947,18 +2932,15 @@</span><br><span> </span><br><span=
>         const struct buffer *buf =3D reliable_send(ks-&gt;send_reliable, =
&amp;opcode);</span><br><span>         ASSERT(buf);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        struct buffer b =3D *buf;</span><br=
><span>         INCR_SENT;</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        write_control_auth(session, ks, &amp;b, to_l=
ink_addr, opcode, CONTROL_SEND_ACK_MAX, true);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        *to_link =3D b;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        write_control_auth(session, ks, buf, &=
amp;multi-&gt;to_link_buf, to_link_addr, opcode,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                           CONTROL_SEND_ACK_MA=
X, true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        *t=
o_link =3D multi-&gt;to_link_buf;</span><br><span>         dmsg(D_TLS_DEBUG=
, &quot;Reliable -&gt; TCP/UDP&quot;);</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        /* This changed the state of the=
 outgoing buffer=2E In order to avoid</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-         * running this function again/further and invalida=
ting the key_state</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
      * buffer and accessing the buffer that is now in to_link after it bei=
ng</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         * freed fo=
r a potential error, we shortcircuit exiting of the outer</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-         * process here=2E */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        /* This changed the s=
tate of the outgoing buffer=2E Stop this</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+         * processing pass so that the event loop can =
send the packet=2E */</span><br><span>         return false;</span><br><spa=
n>     }</span><br><span> </span><br><span>@@ -3198,13 +3180,13 @@</span><b=
r><span>             session-&gt;opt-&gt;aead_usage_limit,</span><br><span>=
             ks-&gt;crypto_options=2Ekey_ctx_bi=2Edecrypt=2Eplaintext_block=
s + ks-&gt;n_packets,</span><br><span>             session-&gt;opt-&gt;aead=
_usage_limit);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 key_state_soft_reset(session, to_link);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        key_state_soft_reset(session);</span><br><span=
>     }</span><br><span> </span><br><span>     /* Kill lame duck key transi=
tion_window seconds after primary key negotiation */</span><br><span>     i=
f (lame_duck_must_die(session, wakeup))</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        key_state_free(ks_lame, tr=
ue, to_link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  key_state_free(ks_lame, true);</span><br><span>         msg(D_TLS_DEBUG_L=
OW, &quot;TLS: tls_process: killed expiring key&quot;);</span><br><span>   =
  }</span><br><span> </span><br><span>@@ -3253,8 +3235,9 @@</span><br><span=
>         {</span><br><span>             struct buffer buf =3D ks-&gt;ack_w=
rite_buf;</span><br><span>             ASSERT(buf_init(&amp;buf, multi-&gt;=
opt=2Eframe=2Ebuf=2Eheadroom));</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            write_control_auth(session, ks, &amp;buf, to_link_add=
r, P_ACK_V1, RELIABLE_ACK_SIZE, false);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            *to_link =3D buf;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            write_control_auth(session, ks, &am=
p;buf, &amp;multi-&gt;to_link_buf, to_link_addr, P_ACK_V1,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                               RELIA=
BLE_ACK_SIZE, false);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            *to_link =3D multi-&gt;to_link_buf;</span><br><span>         =
    dmsg(D_TLS_DEBUG, &quot;Dedicated ACK -&gt; TCP/UDP&quot;);</span><br><=
span>         }</span><br><span>     }</span><br><span>@@ -3297,98 +3280,6 =
@@</span><br><span>     return false;</span><br><span> }</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-check_keystate_buf_not_used(stru=
ct buffer *to_link, const struct key_state *ks)</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    if (ks-&gt;state =3D=3D S_UNDEF || !to_link || !to_link-&gt;data)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        return;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    c=
onst uint8_t *dataptr =3D to_link-&gt;data;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    /* we don&#39;t expect send_reliable to be NULL when state is</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-     * not S_UNDEF, but people=
 have reported crashes nonetheless,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-     * therefore we better catch this event, report and exit=
=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     */</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    if (!ks-&gt;send_reliable)</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        msg(M_FATAL,</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            &quot;ERROR: ks=2Esend_relia=
ble (key-id %d), is NULL &quot;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-            &quot;while key state is %s=2E Exiting=2E&quot;,</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            ks-&gt;key_id,=
 state_name(ks-&gt;state));</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    for (int j =3D 0; j &lt; ks=
-&gt;send_reliable-&gt;size; j++)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    if (ks-&gt;send_reliable-&gt;array[j]=2Ebuf=2Edata =3D=3D dataptr)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            msg(M_INFO,</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                &quot;Warning buffer=
 of freed TLS session is still in&quot;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-                &quot; use (key-id %d, ks=2Esend_reliable=
-&gt;array[%d])&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                ks-&gt;key_id, j);</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     goto used;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-    if (ks-&gt;ack_write_buf=2Edata =3D=3D dataptr)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO, &quot;Warning buffer =
of freed TLS session is still in use &quot;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                    &quot;(ks=2Eack_write_buf, key-id=
 %d)&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  ks-&gt;key_id);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        goto used;</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    return;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-used:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    to_link-&gt=
;len =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    to_lin=
k-&gt;data =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-/**</span><br><span style=3D"color: hsl(0, =
100%, 40%);">- * This is a safe guard function to double check that a buffe=
r from a session is</span><br><span style=3D"color: hsl(0, 100%, 40%);">- *=
 not used in a session to avoid a use after free=2E</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * @param to_link</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">- * @param session</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">- */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-static void</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-check_session_buf_not_u=
sed(struct buffer *to_link, struct tls_session *session)</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    if (!to_link || !to_link-&gt;data)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        return;</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    co=
nst uint8_t *dataptr =3D to_link-&gt;data;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    /* Checks buffers in tls_wrap */</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    if (session-&gt;tls_wrap=2Ework=2Edata =3D=3D dataptr)</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO, &quot;Warning buffe=
r of freed TLS session is &quot;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                    &quot;still in use (tls_wrap=2Ework=2Edata)&=
quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        goto u=
sed;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    if (session-&gt;tls_wrap_rene=
g=2Ework=2Edata =3D=3D dataptr)</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  msg(M_INFO, &quot;Warning buffer of freed TLS session is &quot;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    &quot;still=
 in use (tls_wrap_reneg=2Ework=2Edata)&quot;);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        goto used;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (int i =
=3D 0; i &lt; KS_SIZE; i++)</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        co=
nst struct key_state *ks =3D &amp;session-&gt;key[i];</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        check_keystate_buf_not_used(to_link=
, ks);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    return;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-used:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 to_link-&gt;len =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    to_link-&gt;data =3D 0;</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    /* for debugging, you can add an ASSERT(0); here to trigger an =
abort */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><=
span> /*</span><br><span>  * Called by the top-level event loop=2E</span><b=
r><span>  *</span><br><span>@@ -3477,11 +3368,11 @@</span><br><span>       =
          if (i =3D=3D TM_ACTIVE &amp;&amp; ks_lame-&gt;state &gt;=3D S_GEN=
ERATED_KEYS</span><br><span>                     &amp;&amp; !multi-&gt;opt=
=2Esingle_session)</span><br><span>                 {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    move_session(multi, TM_=
LAME_DUCK, TM_ACTIVE, true, to_link);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+                    move_session(multi, TM_LAME_DUCK, TM_=
ACTIVE, true);</span><br><span>                 }</span><br><span>         =
        else</span><br><span>                 {</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                    reset_session(multi, session,=
 to_link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
           reset_session(multi, session);</span><br><span>                 =
}</span><br><span>             }</span><br><span>         }</span><br><span=
>@@ -3543,7 +3434,7 @@</span><br><span>      */</span><br><span>     if (la=
me_duck_must_die(&amp;multi-&gt;session[TM_LAME_DUCK], wakeup))</span><br><=
span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        tl=
s_session_free(&amp;multi-&gt;session[TM_LAME_DUCK], true, to_link);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        tls_session_free(&=
amp;multi-&gt;session[TM_LAME_DUCK], true);</span><br><span>         msg(D_=
TLS_DEBUG_LOW, &quot;TLS: tls_multi_process: killed expiring key&quot;);</s=
pan><br><span>     }</span><br><span> </span><br><span>@@ -3558,7 +3449,7 @=
@</span><br><span>      */</span><br><span>     if (TLS_AUTHENTICATED(multi=
, &amp;multi-&gt;session[TM_INITIAL]=2Ekey[KS_PRIMARY]))</span><br><span>  =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        move_sess=
ion(multi, TM_ACTIVE, TM_INITIAL, true, to_link);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        move_session(multi, TM_ACTIVE, TM_INI=
TIAL, true);</span><br><span>         tas =3D tls_authentication_status(mul=
ti);</span><br><span>         msg(D_TLS_DEBUG_LOW,</span><br><span>        =
     &quot;TLS: tls_multi_process: initial untrusted &quot;</span><br><span=
>@@ -4054,7 +3945,7 @@</span><br><span>                 goto done;</span><b=
r><span>             }</span><br><span> </span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            key_state_soft_reset(session, NULL);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+            key_state_soft_=
reset(session);</span><br><span> </span><br><span>             dmsg(D_TLS_D=
EBUG, &quot;TLS: received P_CONTROL_SOFT_RESET_V1 s=3D%d sid=3D%s&quot;, i,=
</span><br><span>                  session_id_print(&amp;sid, &amp;gc));</s=
pan><br><span>diff --git a/src/openvpn/ssl_common=2Eh b/src/openvpn/ssl_com=
mon=2Eh</span><br><span>index fe333a3=2E=2E3736cc2 100644</span><br><span>-=
-- a/src/openvpn/ssl_common=2Eh</span><br><span>+++ b/src/openvpn/ssl_commo=
n=2Eh</span><br><span>@@ -634,6 +634,13 @@</span><br><span>      */</span><=
br><span>     struct link_socket_actual to_link_addr;</span><br><span> </sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    /**</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+     * This typically holds outgoin=
g packets from session or key state to</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+     * avoid lifecycle issues when these are freed or mo=
ved before the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
* packet is written to the link=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+     */</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct buffer to_link_buf;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span>     int n_sessions; /**&lt; Number of sessi=
ons negotiated thus</span><br><span>                      *   far=2E */</sp=
an><br><span>     enum multi_status multi_state;</span><br><span>diff --git=
 a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=2Ec</span><br><span>index =
80e365e=2E=2E2949b2e 100644</span><br><span>--- a/src/openvpn/ssl_pkt=2Ec</=
span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</span><br><span>@@ -169,10 +16=
9,14 @@</span><br><span> }</span><br><span> </span><br><span> void</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-write_control_auth(struct tls_=
session *session, struct key_state *ks, struct buffer *buf,</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                   struct link_socket=
_actual **to_link_addr, int opcode, int max_ack,</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                   bool prepend_ack)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+write_control_auth(struct tls_s=
ession *session, struct key_state *ks, const struct buffer *payload,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                   struct =
buffer *out, struct link_socket_actual **to_link_addr, int opcode,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                   int max_a=
ck, bool prepend_ack)</span><br><span> {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    /* Work on a copy so that tls_wrap_control can poi=
nt it at another</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
  * buffer without modifying the caller&#39;s buffer */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D *payload;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     A=
SSERT(ks-&gt;key_id &gt;=3D 0 &amp;&amp; ks-&gt;key_id &lt;=3D P_KEY_ID_MAS=
K);</span><br><span>     /* this writes the message id and ACK array, which=
 only these opcodes have */</span><br><span>     ASSERT(opcode_is_reliable_=
control(opcode));</span><br><span>@@ -188,14 +192,20 @@</span><br><span>   =
  }</span><br><span> </span><br><span>     ASSERT(link_socket_actual_define=
d(&amp;ks-&gt;remote_addr));</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    ASSERT(reliable_ack_write(ks-&gt;rec_ack, ks-&gt;lru_acks, buf, =
&amp;ks-&gt;session_id_remote, max_ack,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    ASSERT(reliable_ack_write(ks-&gt;rec_ack, ks-&gt;lr=
u_acks, &amp;buf, &amp;ks-&gt;session_id_remote, max_ack,</span><br><span> =
                              prepend_ack));</span><br><span> </span><br><s=
pan>     msg(D_TLS_DEBUG, &quot;%s(): %s&quot;, __func__, packet_opcode_nam=
e(opcode));</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    tls_wrap_control(tls_session_get_tls_wrap(session, ks-&gt;key_i=
d), header, buf,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 tls_wrap_control(tls_session_get_tls_wrap(session, ks-&gt;key_id), header,=
 &amp;buf,</span><br><span>                      &amp;session-&gt;session_i=
d);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* buf points to memory owned by ks or session (the payload</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+     * buffer or the tls_wrap=
 work buffer)=2E  Either can be freed before</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+     * the packet is written to the link, so copy =
the packet to out=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    ASSERT(buf_init(out, buf=2Eoffset));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    ASSERT(buf_copy(out, &amp;buf));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     *to_link_ad=
dr =3D &amp;ks-&gt;remote_addr;</span><br><span> }</span><br><span> </span>=
<br><span>diff --git a/src/openvpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh</s=
pan><br><span>index d5973691=2E=2E4390b3f 100644</span><br><span>--- a/src/=
openvpn/ssl_pkt=2Eh</span><br><span>+++ b/src/openvpn/ssl_pkt=2Eh</span><br=
><span>@@ -227,10 +227,29 @@</span><br><span> bool check_session_hmac_and_p=
kt_id(struct tls_pre_decrypt_state *state, const struct openvpn_sockaddr *f=
rom,</span><br><span>                                    const uint8_t *key=
, int handwindow, bool pkt_is_ack);</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-/*</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- * Write a control channel authentication record=2E</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ * Write a control channel packet: add the ACK=
s, the opcode and session id</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * header and the tls-auth/tls-crypt wrapping to \c payload=2E</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * @param session           the TLS sess=
ion the packet belongs to</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * @param ks                the key state the packet belongs to</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param payload        =
   the packet payload=2E Its data is left</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ *                          unchanged, but the space =
around it in its</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
                         buffer is used to build the packet=2E</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * @param out               buff=
er the finished packet is written to, at</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *                          the offset it was built at=
=2E It must be owned</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *                          by the caller, not share memory with \c payloa=
d</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *                =
          or the tls_wrap work buffers, and have room for</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *                          the packe=
t at that offset (a buffer of</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *                          BUF_SIZE() of the session&#39;s frame=
 does)=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param =
to_link_addr      set to the address the packet is sent to</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * @param opcode            opcode o=
f the packet</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @par=
am max_ack           maximum number of ACKs to add</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * @param prepend_ack       add the ACKs in =
front of the payload instead</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ *                          of writing them into it</span><br><spa=
n>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-void write_cont=
rol_auth(struct tls_session *session, struct key_state *ks, struct buffer *=
buf,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void write_cont=
rol_auth(struct tls_session *session, struct key_state *ks,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                        const struc=
t buffer *payload, struct buffer *out,</span><br><span>                    =
     struct link_socket_actual **to_link_addr, int opcode, int max_ack,</sp=
an><br><span>                         bool prepend_ack);</span><br><span> <=
/span><br><span>diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec b/tests/=
unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 2d95065=2E=2E9b12bdb =
100644</span><br><span>--- a/tests/unit_tests/openvpn/test_pkt=2Ec</span><b=
r><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>@@ -898=
,6 +898,108 @@</span><br><span>     free_tas(&amp;tas_server);</span><br><s=
pan> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/* write_control_auth() writes the finished packet to the out buffer o=
f the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * caller, so =
the packet stays valid when the buffers of the session and key</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * state are reused or freed bef=
ore it is sent=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check_w=
rite_control_auth_out_buf(struct tls_wrap_ctx *wrap, struct tls_wrap_ctx *p=
eer_wrap)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_options opt =
=3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    opt=
=2Eserver =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_sess=
ion session =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    session=2Eopt =3D &amp;opt;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    session=2Etls_wrap =3D *wrap;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    session=2Esession_id =3D (struct session_i=
d){ { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
truct reliable_ack rec_ack =3D { =2Elen =3D 1, =2Epacket_id =3D { 7 } };</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct reliable_ac=
k lru_acks =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct key_state ks =3D { 0 };</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    ks=2Erec_ack =3D &amp;rec_ack;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ks=2Elru_acks =3D &amp;lru_acks;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    ks=2Esession_id_remo=
te =3D (struct session_id){ { 8, 7, 6, 5, 4, 3, 2, 1 } };</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    ks=2Eremote_addr=2Edest=2Eaddr=2E=
sa=2Esa_family =3D AF_INET;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ks=2Eremote_addr=2Edest=2Eaddr=2Ein4=2Esin_addr=2Es_addr =3D ht=
onl(0x01020304);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    const uint8_t data=
[] =3D &quot;control channel payload&quot;;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    struct buffer payload =3D alloc_buf(1600);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer out =
=3D alloc_buf(1600);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* a control p=
acket with the ACK in front of its payload, as sent from</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * the reliability layer, and a de=
dicated ACK packet */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    for (int i =3D 0; i &lt; 2; i++)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        const bool dedicated_ack =3D (i =3D=3D 1);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        const size_t len =3D dedicated_=
ack ? 0 : sizeof(data);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_=
true(buf_init(&amp;payload, 200));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        assert_true(buf_write(&amp;payload, data, len));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        struct link_socket_actual *to_lin=
k_addr =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     write_control_auth(&amp;session, &amp;ks, &amp;payload, &amp;out, &amp=
;to_link_addr,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                      dedicated_ack ? P_ACK_V1 : P_CONTROL_V1, RELIABLE_ACK=
_SIZE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
              !dedicated_ack);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
assert_ptr_equal(to_link_addr, &amp;ks=2Eremote_addr);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(BLEN(&amp;paylo=
ad), len);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        a=
ssert_memory_equal(BPTR(&amp;payload), data, len);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        assert_true(BLENZ(&amp;out) &gt; len=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        /* the packet is still intac=
t after the session buffers are overwritten */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        memset(payload=2Edata, 0x55, (size_t)pay=
load=2Ecapacity);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      if (session=2Etls_wrap=2Ework=2Edata)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            memset(session=2Etls_wrap=2Ework=2Edata, 0x55, (s=
ize_t)session=2Etls_wrap=2Ework=2Ecapacity);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    struct link_socket_actual from =3D { 0 };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        assert_true(read_control_auth(&amp;out, p=
eer_wrap, &amp;from, &amp;opt));</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  struct reliable_ack ack;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        struct session_id sid;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        assert_true(reliable_ack_parse(&amp;out, &amp;ack=
, &amp;sid));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  assert_int_equal(ack=2Elen, 1);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        assert_int_equal(ack=2Epacket_id[0], 7);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        assert_memory_equal(&amp=
;sid, &amp;ks=2Esession_id_remote, SID_SIZE);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        assert_int_equal(BLEN(&amp;out), len);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_memory_=
equal(BPTR(&amp;out), data, len);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_buf(&amp;o=
ut);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_buf(&a=
mp;payload);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+test_write_control_auth_out_buf(void **ut_state)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x22446688;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    struct tls_wrap_ctx none =3D { =2Emode =3D TLS_WRAP_=
NONE };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_wr=
ite_control_auth_out_buf(&amp;none, &amp;none);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    struct tls_auth_standalone tas_client =3D init_tas_auth(KEY_DI=
RECTION_INVERSE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct tls_auth_standalone tas_server =3D init_tas_auth(KEY_DIRECTION_NOR=
MAL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_=
init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quo=
t;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_i=
d_init(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&q=
uot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    reset_=
packet_id_send(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id=2Esend);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    check_write_control_au=
th_out_buf(&amp;tas_client=2Etls_wrap, &amp;tas_server=2Etls_wrap);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas=
_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    packet_id_free(&amp;tas_server=2Etls_wrap=2Eopt=2Epa=
cket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_t=
as(&amp;tas_client);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    free_tas(&amp;tas_server);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tas=
_client =3D init_tas_crypt(false);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    tas_server =3D init_tas_crypt(true);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_client=2Etl=
s_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    packet_id_init(&amp;tas_server=2E=
tls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    reset_packet_id_send(&amp;tas_c=
lient=2Etls_wrap=2Eopt=2Epacket_id=2Esend);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    check_write_control_auth_out_buf(&amp;tas_clien=
t=2Etls_wrap, &amp;tas_server=2Etls_wrap);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=
=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    p=
acket_id_free(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_client);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_s=
erver);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> static void<=
/span><br><span> test_extract_control_message(void **ut_state)</span><br><s=
pan> {</span><br><span>@@ -953,6 +1055,7 @@</span><br><span>         cmocka=
_unit_test(test_control_v2_standalone_plain),</span><br><span>         cmoc=
ka_unit_test(test_control_v2_standalone_tls_auth),</span><br><span>        =
 cmocka_unit_test(test_control_v2_standalone_tls_crypt),</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_write_co=
ntrol_auth_out_buf),</span><br><span>         cmocka_unit_test(test_extract=
_control_message),</span><br><span>         cmocka_unit_test(test_tlv_write=
_u16_wire_format),</span><br><span>         cmocka_unit_test(test_tlv_heade=
r_roundtrip),</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail">change 2002</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-=
Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master =
</div>
<div style=3D"display:none"> Gerrit-Change-Id: I379c36e1557178d22d3e=
e27cd6ed51b5c3a2e793 </div>
<div style=3D"display:none"> Gerrit-Change-Numb=
er: 2002 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div=
 style=3D"display:none"> Gerrit-Owner: Alejandro &lt;alepacheco99@gmail=2Ec=
om&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antonio Quartul=
li &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenh=
eld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Ka=
rger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit=
-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

=
</body></html>
--i4aC2xe0B1k=--


--===============8368810178195148343==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8368810178195148343==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8368810178195148343==--

