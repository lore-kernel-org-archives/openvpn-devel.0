Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6DF606A334
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h8+f2cFo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G391bvb8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=djZD00vi;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Pd6NsOhq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O4Wy/lou+WJIX1OSnzJbVbkNRmZwKL+dR3qvHP4KGQE=; b=h8+f2cFobtVDRiDT5g5YqmU46/
	CDF+1XGPOumhLFdMLpgKVq3f+rAj74ATjcPTg78Q2xRH+aBEJXjk/GtsxkW1i8Lg3ph1YiLAnhzaN
	wMyqCMplc/LsilFOP0qJVM3boNyQTKYA8ajeTitILK/5HvCDwqYy9BRekHoIMUqq0OcE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfZxM-000000008LH-3PzV;
	Mon, 21 Dec 2026 09:45:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfZxL-000000008L8-1d1u
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 09:45:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GXVO/qDONWzR9RIz3qaTcXZ583oa4sV2f9m6cwTAOCs=; b=G391bvb8NsQlNw2xI/BN+iNoA5
 Wbta6QY6ZdgUNSYiT3+wVFrI493uXNC4Olz4MJIUGXR90v1Ofi7UsfZTK+VSzfFNHeId2in8MVNuw
 U/VFdgNMrR5JdNqCmoZtD8sG08gsL+L6X6lzDdewx0ox6VZkkHYKjSyUc4PuO5OobhLM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GXVO/qDONWzR9RIz3qaTcXZ583oa4sV2f9m6cwTAOCs=; b=djZD00viBT3B4gvopnEFEG+x5C
 GJQ2S1U+kfh3DUiLhbKNfkZFIMJBzmd79bG4+LPIQyznmxwea6dTc3kV6aAqLUX9aLSHMwKmhvsyw
 f+8fX65QekZmC6O69fIJ8CX7YwVjUBZyW+lO8mEn0oamjwmvoRDq/iL/FCOF1dmBcx1o=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfZxG-000000004KI-2s19 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 09:45:23 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so6677135e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 01:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797846312; x=1798451112; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GXVO/qDONWzR9RIz3qaTcXZ583oa4sV2f9m6cwTAOCs=;
 b=Pd6NsOhqT6wpWFyTVgmgou05CrkmvSZGmX312qrdu5J5k7Q1hAo7Pqp+QRH2m/F7u5
 aZOsCfc9GUUd6Q3alTz16zvoqC1XFwDaBTy+mx6IiG0KY4GJxY2GNfIhQweHHY29GHZA
 BukSmdjqvsUnxcf69RF1hzGwWepnaWWvozaMyMj4NOXafThhFfGp2EkFDb1dmRLY4+f1
 5ZO1aD5V3aYuw56iXWU2W0MhuWuvgcyVurvWIwZj2ki6wMNM9HT+ooNtXl9zBkh+wNJV
 X3su0qairrrLbdCBghLVsyIv3EFv/4gCQymjYDk6DKatk7GG2vkV1Zzv6gL3vAVTPwzp
 gg+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846312; x=1798451112;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GXVO/qDONWzR9RIz3qaTcXZ583oa4sV2f9m6cwTAOCs=;
 b=c2PQ2zbJne98nhyXuDRQuMHAVqPU4wUSdCccSjodBLsPjLIgni8QLpJ+HzwYfyomDf
 6pAJD0ti5czDNJ8Ny2D7t7X7+viRgukO5ZUFfVgIjffnWdudBVHCCG/l2I5aRIY7S7dr
 r1C+zBQWIrbEXMjVXuf2jny8mYzibgDFrzta8c2V2t07yCduEL90Sq3z+ay9FMGPr+pt
 k8KYWY8zNYa4as8v85WZtJSXpwzx66b8P0+eChKp+mDKDUmIOQaDvgHPQev5tEkVr4kR
 i7vcpR9HY+GYZ03qtcWpeOsa8CT5b1AcfS4sb2ZTjZtM79s8sn8ZDCvncThto/uQzUKt
 HOtw==
X-Gm-Message-State: AB4q+uFGhChyUxt2JzYBayzE2Ih0ytnxicT9VPpGra2kCL1NP1XO1mif
 /6KqDWpHKCsTh4n9PeDXVG4/HW7EsN1odH7VEoDJLH4pdrORQu3dllNlxfcMUrWdgMpWUYuQUsJ
 FrT5ossoVz0FrNLwUP6zOl5KFH+DeLua15Fv8AM8QV8WilRkdx7p883QTWkPIRHOkrPwc
X-Gm-Gg: AZFdTZcvd07ycN5RJsVbeGFugV2fALGLGcvm3EopRoxkKGUH3G/OoyD+GJcdj0qH8Ur
 CTo/6hvpm1T0bis4HMGuFpZbT/+w7iKjeEbISwZq7jpoen/LWfQudfbIXqvir75Mu55jhv/LNCD
 RRKvh5wDotEwkQqE55WYYN+oztzDcTgWpZIP1MevmCIbj8HqsgmPwc3OhT1/buZccBMoxz432nD
 07wyuraDHiBlIwIOhokO5ervgKsulMgBYN7B4s1JSsppozdTdX5Dy4G1HKq8xff9j6hkQDb6gSz
 iBWxT8Q4+RFiubwUbsadj6jhC/KoQeT3BSw5Mc/b4NzyLkOCUPQa96aOoBuMyfYNekR5JjxcaiI
 rKnE4K/FxYvGJiD7sCooUbek8LtCuV2se/KsKRfdIlLw3UhKx3FcjkzVR9GEMPKsn2v9viY6ON/
 e8oIBNYCqX7Teqi6XHFIuc+rHNjyWrHvcjV5hGGenh4DTIbYiNjkR8hvx5G8inLx6uEft/Ghjvf
 2netIyR1zrSYCLZjSirgKaAO+k5tiVTSLSjpxwmlHgFB3w/ro2bTMD8OKofbl0vKBALWzlNWPRd
 VVty/jeOB+4K0PCjcM5ST6LNFbc4qGQf6nR/wvAFmdi5R+oyFWDxTCwHd/LeMYeo/el9cgIwieC
 otqaVXxxcUsQTtVnDhjOUn3NwRQEqOpXgwxeIMSw5nRCuVCzIuTp6NYVnPQOV4krwFmM2JBm1iR
 hFNrDdIRNk0XJ4WreJvgnxye7GPLI39I+Zs9bLIsLOWxDoqOvEjfYrC6FJun0=
X-Received: by 2002:a05:600c:46ce:b0:4bc:2e89:8d05 with SMTP id
 5b1f17b1804b1-4bdb273405bmr107708485e9.3.1797846311478; 
 Mon, 21 Dec 2026 01:45:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm201299965e9.3.2026.12.21.01.45.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:45:10 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 09:45:08 +0000
To: Alejandro <alepacheco99@gmail.com>, Lev Stipakov <lstipakov@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Steffan Karger <steffan@karger.me>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
X-Gerrit-Change-Number: 2002
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2002?usp=email>
X-Gerrit-Commit: b9612ed53cc11485279db31f9e9a67ba5d892b1e
In-Reply-To: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
References: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkyMjU0MDY4MDAwLkkzNzljMzZlMTU1NzE3OGQyMmQzZWUyN2NkNmVkNTFiNWMzYTJlNzkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3bcb61a186ce9623c7e04efc44e28b87cdc6defc-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xfZxG-000000004KI-2s19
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2459123156819170553=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2459123156819170553==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gNzmtuhc06w="; charset=UTF-8

--gNzmtuhc06w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#6) to the change originally cre=
ated by Alejandro=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=
=3Demail )


Change subject: Keep the outgoing control packet in a buffer o=
wned by tls_multi
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Keep the outgoing control packet in a buffer owned by tls_multi

tls_m=
ulti_process() returns the outgoing control packet in to_link=2E
Until now =
to_link pointed into memory owned by a session or key state:
the reliable s=
end buffer, ks->ack_write_buf, or the tls_wrap or
tls_wrap_reneg work buffe=
r=2E  When that session or key state was freed
or reset before the packet w=
as written to the link, to_link was left
pointing to freed memory=2E  This =
caused CVE-2023-46850, CVE-2026-40215,
CVE-2026-12996, CVE-2026-13117 and C=
VE-2026-84471=2E

The fixes so far added check_session_buf_not_used() and
c=
heck_keystate_buf_not_used(), which compare to_link against a list of
the b=
uffers of a session or key state before it is freed and drop the
packet on =
a match=2E  This only works as long as the list names every
buffer a packet=
 can end up in and every caller that frees a session or
key state passes to=
_link down: key_state_soft_reset() is called without
it from tls_pre_decryp=
t() and tls_session_soft_reset()=2E

Fix the ownership instead=2E  write_co=
ntrol_auth() now copies the
finished packet into a buffer the caller owns, =
and tls_multi_process()
returns it in multi->to_link_buf, which lives as lo=
ng as the tls_multi,
like multi->to_link_addr already does for the address=
=2E  Freeing or
moving sessions and key states no longer affects a pending =
packet, so
the checks and the to_link parameters of key_state_free(),
tls_s=
ession_free(), move_session(), reset_session() and
key_state_soft_reset() a=
re removed=2E  A packet that is pending when its
session is freed is now se=
nt instead of dropped; the peer handles it
like any late packet of that ses=
sion=2E

The copy costs one memcpy of a control channel packet=2E  The new =
unit
test checks that the packet written by write_control_auth() stays
inta=
ct and valid after the buffers it was built from are overwritten,
with no w=
rapping, tls-auth and tls-crypt=2E

Change-Id: I379c36e1557178d22d3ee27cd6e=
d51b5c3a2e793
Signed-off-by: Alejandro Pacheco <alepacheco99@gmail=2Ecom>
G=
errit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002
Message-Id: <202=
61220094055=2E7017-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archi=
ve=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42820=2Ehtml
Signed-off=
-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl=2Ec
M src=
/openvpn/ssl_common=2Eh
M src/openvpn/ssl_pkt=2Ec
M src/openvpn/ssl_pkt=2Eh=

M tests/unit_tests/openvpn/test_pkt=2Ec
5 files changed, 177 insertions(+)=
, 147 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/02/2002/6

diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=
=2Ec
index 527d056=2E=2E86543e8 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/=
openvpn/ssl=2Ec
@@ -98,14 +98,6 @@
 
 #endif /* ifdef MEASURE_TLS_HANDSHAKE=
_STATS */
 
-/* forward decleration since tls_process needs this function p=
rototype */
-static void
-check_session_buf_not_used(struct buffer *to_link=
, struct tls_session *session);
-
-static void
-check_keystate_buf_not_used=
(struct buffer *to_link, const struct key_state *ks);
-
-
 /**
  * Limit th=
e reneg_bytes value when using a small-block (<128 bytes) cipher=2E
  *
@@ =
-918,15 +910,10 @@
  *                       cleaned up=2E
  * @param clear=
        - Whether the memory allocated for the \a ks object
  *            =
           should be overwritten with 0s=2E
- *
- * @param to_link      - i=
f not NULL, check that the buffer does not contain
- *                     =
  any pointer to one of the internal structs of ks
  */
 static void
-key_s=
tate_free(struct key_state *ks, bool clear, struct buffer *to_link)
+key_st=
ate_free(struct key_state *ks, bool clear)
 {
-    check_keystate_buf_not_u=
sed(to_link, ks);
-
     ks->state =3D S_UNDEF;
 
     key_state_ssl_free(&=
ks->ks_ssl);
@@ -1075,14 +1062,10 @@
  *                       object shoul=
d be overwritten with 0s=2E This
  *                       implicitly sets =
many states to 0/false,
  *                       e=2Eg=2E the validity of =
the keys in the structure
- * @param to_link      - if not NULL, check that=
 the buffer does not contain
- *                       any pointer to one o=
f the internal structs of ks
- *
  */
 static void
-tls_session_free(struct=
 tls_session *session, bool clear, struct buffer *to_link)
+tls_session_fre=
e(struct tls_session *session, bool clear)
 {
-    check_session_buf_not_us=
ed(to_link, session);
     tls_wrap_free(&session->tls_wrap);
     tls_wrap=
_free(&session->tls_wrap_reneg);
 
@@ -1091,7 +1074,7 @@
         /* we don=
't need clear=3Dtrue for this call since
          * the structs are part o=
f session and get cleared
          * as part of session */
-        key_st=
ate_free(&session->key[i], false, to_link);
+        key_state_free(&sessio=
n->key[i], false);
     }
 
     free(session->common_name);
@@ -1110,16 +1=
093,14 @@
 
 
 static void
-move_session(struct tls_multi *multi, int dest,=
 int src, bool reinit_src,
-             struct buffer *to_link)
+move_sess=
ion(struct tls_multi *multi, int dest, int src, bool reinit_src)
 {
-    ch=
eck_session_buf_not_used(to_link, &multi->session[dest]);
     msg(D_TLS_DE=
BUG_LOW, "TLS: move_session: dest=3D%s src=3D%s reinit_src=3D%d",
         =
session_index_name(dest), session_index_name(src), reinit_src);
     ASSERT=
(src !=3D dest);
     ASSERT(src >=3D 0 && src < TM_SIZE);
     ASSERT(dest=
 >=3D 0 && dest < TM_SIZE);
-    tls_session_free(&multi->session[dest], fa=
lse, to_link);
+    tls_session_free(&multi->session[dest], false);
     mu=
lti->session[dest] =3D multi->session[src];
 
     if (reinit_src)
@@ -1135=
,9 +1116,9 @@
 }
 
 static void
-reset_session(struct tls_multi *multi, str=
uct tls_session *session, struct buffer *to_link)
+reset_session(struct tls=
_multi *multi, struct tls_session *session)
 {
-    tls_session_free(sessio=
n, false, to_link);
+    tls_session_free(session, false);
     tls_session=
_init(multi, session);
 }
 
@@ -1211,6 +1192,8 @@
 tls_multi_init_finalize(=
struct tls_multi *multi, int tls_mtu)
 {
     tls_init_control_channel_fram=
e_parameters(&multi->opt=2Eframe, tls_mtu);
+    multi->to_link_buf =3D all=
oc_buf((size_t)BUF_SIZE(&multi->opt=2Eframe));
+
     /* initialize the act=
ive and untrusted sessions */
 
     tls_session_init(multi, &multi->sessio=
n[TM_ACTIVE]);
@@ -1303,9 +1286,11 @@
 
     for (int i =3D 0; i < TM_SIZE;=
 ++i)
     {
-        tls_session_free(&multi->session[i], false, NULL);
+ =
       tls_session_free(&multi->session[i], false);
     }
 
+    free_buf(=
&multi->to_link_buf);
+
     if (clear)
     {
         secure_memzero(mult=
i, sizeof(*multi));
@@ -1836,13 +1821,13 @@
  * active key=2E
  */
 static =
void
-key_state_soft_reset(struct tls_session *session, struct buffer *to_l=
ink)
+key_state_soft_reset(struct tls_session *session)
 {
     struct key_=
state *ks =3D &session->key[KS_PRIMARY];        /* primary key */
     stru=
ct key_state *ks_lame =3D &session->key[KS_LAME_DUCK]; /* retiring key */
 =

     ks->must_die =3D now + session->opt->transition_window;    /* remaini=
ng lifetime of old key */
-    key_state_free(ks_lame, false, to_link);
+  =
  key_state_free(ks_lame, false);
     *ks_lame =3D *ks;
 
     key_state_i=
nit(session, ks);
@@ -1853,7 +1838,7 @@
 void
 tls_session_soft_reset(struc=
t tls_multi *tls_multi)
 {
-    key_state_soft_reset(&tls_multi->session[TM=
_ACTIVE], NULL);
+    key_state_soft_reset(&tls_multi->session[TM_ACTIVE]);=

 }
 
 /*
@@ -2947,18 +2932,15 @@
 
         const struct buffer *buf =3D r=
eliable_send(ks->send_reliable, &opcode);
         ASSERT(buf);
-        st=
ruct buffer b =3D *buf;
         INCR_SENT;
 
-        write_control_auth(s=
ession, ks, &b, to_link_addr, opcode, CONTROL_SEND_ACK_MAX, true);
-       =
 *to_link =3D b;
+        write_control_auth(session, ks, buf, &multi->to_l=
ink_buf, to_link_addr, opcode,
+                           CONTROL_SEND_ACK=
_MAX, true);
+        *to_link =3D multi->to_link_buf;
         dmsg(D_TLS_=
DEBUG, "Reliable -> TCP/UDP");
 
-        /* This changed the state of the =
outgoing buffer=2E In order to avoid
-         * running this function agai=
n/further and invalidating the key_state
-         * buffer and accessing t=
he buffer that is now in to_link after it being
-         * freed for a pot=
ential error, we shortcircuit exiting of the outer
-         * process here=
=2E */
+        /* This changed the state of the outgoing buffer=2E Stop th=
is
+         * processing pass so that the event loop can send the packet=
=2E */
         return false;
     }
 
@@ -3198,13 +3180,13 @@
            =
 session->opt->aead_usage_limit,
             ks->crypto_options=2Ekey_ctx_=
bi=2Edecrypt=2Eplaintext_blocks + ks->n_packets,
             session->opt-=
>aead_usage_limit);
-        key_state_soft_reset(session, to_link);
+     =
   key_state_soft_reset(session);
     }
 
     /* Kill lame duck key trans=
ition_window seconds after primary key negotiation */
     if (lame_duck_mu=
st_die(session, wakeup))
     {
-        key_state_free(ks_lame, true, to_l=
ink);
+        key_state_free(ks_lame, true);
         msg(D_TLS_DEBUG_LOW,=
 "TLS: tls_process: killed expiring key");
     }
 
@@ -3253,8 +3235,9 @@
 =
        {
             struct buffer buf =3D ks->ack_write_buf;
           =
  ASSERT(buf_init(&buf, multi->opt=2Eframe=2Ebuf=2Eheadroom));
-           =
 write_control_auth(session, ks, &buf, to_link_addr, P_ACK_V1, RELIABLE_ACK=
_SIZE, false);
-            *to_link =3D buf;
+            write_control_au=
th(session, ks, &buf, &multi->to_link_buf, to_link_addr, P_ACK_V1,
+       =
                        RELIABLE_ACK_SIZE, false);
+            *to_link =
=3D multi->to_link_buf;
             dmsg(D_TLS_DEBUG, "Dedicated ACK -> TC=
P/UDP");
         }
     }
@@ -3297,98 +3280,6 @@
     return false;
 }
 
-=
static void
-check_keystate_buf_not_used(struct buffer *to_link, const stru=
ct key_state *ks)
-{
-    if (ks->state =3D=3D S_UNDEF || !to_link || !to_l=
ink->data)
-    {
-        return;
-    }
-
-    const uint8_t *dataptr =3D=
 to_link->data;
-
-    /* we don't expect send_reliable to be NULL when sta=
te is
-     * not S_UNDEF, but people have reported crashes nonetheless,
- =
    * therefore we better catch this event, report and exit=2E
-     */
-  =
  if (!ks->send_reliable)
-    {
-        msg(M_FATAL,
-            "ERROR:=
 ks=2Esend_reliable (key-id %d), is NULL "
-            "while key state is=
 %s=2E Exiting=2E",
-            ks->key_id, state_name(ks->state));
-    }=

-
-    for (int j =3D 0; j < ks->send_reliable->size; j++)
-    {
-       =
 if (ks->send_reliable->array[j]=2Ebuf=2Edata =3D=3D dataptr)
-        {
- =
           msg(M_INFO,
-                "Warning buffer of freed TLS sessio=
n is still in"
-                " use (key-id %d, ks=2Esend_reliable->array=
[%d])",
-                ks->key_id, j);
-
-            goto used;
-       =
 }
-    }
-
-    if (ks->ack_write_buf=2Edata =3D=3D dataptr)
-    {
-     =
   msg(M_INFO, "Warning buffer of freed TLS session is still in use "
-    =
                "(ks=2Eack_write_buf, key-id %d)",
-            ks->key_id)=
;
-
-        goto used;
-    }
-    return;
-
-used:
-    to_link->len =3D =
0;
-    to_link->data =3D 0;
-}
-
-/**
- * This is a safe guard function to=
 double check that a buffer from a session is
- * not used in a session to =
avoid a use after free=2E
- *
- * @param to_link
- * @param session
- */
-s=
tatic void
-check_session_buf_not_used(struct buffer *to_link, struct tls_s=
ession *session)
-{
-    if (!to_link || !to_link->data)
-    {
-        re=
turn;
-    }
-    const uint8_t *dataptr =3D to_link->data;
-
-    /* Check=
s buffers in tls_wrap */
-    if (session->tls_wrap=2Ework=2Edata =3D=3D da=
taptr)
-    {
-        msg(M_INFO, "Warning buffer of freed TLS session is =
"
-                    "still in use (tls_wrap=2Ework=2Edata)");
-        g=
oto used;
-    }
-    if (session->tls_wrap_reneg=2Ework=2Edata =3D=3D data=
ptr)
-    {
-        msg(M_INFO, "Warning buffer of freed TLS session is "
=
-                    "still in use (tls_wrap_reneg=2Ework=2Edata)");
-     =
   goto used;
-    }
-
-    for (int i =3D 0; i < KS_SIZE; i++)
-    {
-   =
     const struct key_state *ks =3D &session->key[i];
-        check_keysta=
te_buf_not_used(to_link, ks);
-    }
-    return;
-
-used:
-    to_link->le=
n =3D 0;
-    to_link->data =3D 0;
-    /* for debugging, you can add an AS=
SERT(0); here to trigger an abort */
-}
 /*
  * Called by the top-level eve=
nt loop=2E
  *
@@ -3477,11 +3368,11 @@
                 if (i =3D=3D TM_ACT=
IVE && ks_lame->state >=3D S_GENERATED_KEYS
                     && !multi-=
>opt=2Esingle_session)
                 {
-                    move_session=
(multi, TM_LAME_DUCK, TM_ACTIVE, true, to_link);
+                    move_=
session(multi, TM_LAME_DUCK, TM_ACTIVE, true);
                 }
         =
        else
                 {
-                    reset_session(multi, s=
ession, to_link);
+                    reset_session(multi, session);
     =
            }
             }
         }
@@ -3543,7 +3434,7 @@
      */
    =
 if (lame_duck_must_die(&multi->session[TM_LAME_DUCK], wakeup))
     {
-   =
     tls_session_free(&multi->session[TM_LAME_DUCK], true, to_link);
+     =
   tls_session_free(&multi->session[TM_LAME_DUCK], true);
         msg(D_TL=
S_DEBUG_LOW, "TLS: tls_multi_process: killed expiring key");
     }
 
@@ -3=
558,7 +3449,7 @@
      */
     if (TLS_AUTHENTICATED(multi, &multi->session=
[TM_INITIAL]=2Ekey[KS_PRIMARY]))
     {
-        move_session(multi, TM_ACT=
IVE, TM_INITIAL, true, to_link);
+        move_session(multi, TM_ACTIVE, TM=
_INITIAL, true);
         tas =3D tls_authentication_status(multi);
       =
  msg(D_TLS_DEBUG_LOW,
             "TLS: tls_multi_process: initial untrus=
ted "
@@ -4054,7 +3945,7 @@
                 goto done;
             }
 
- =
           key_state_soft_reset(session, NULL);
+            key_state_soft=
_reset(session);
 
             dmsg(D_TLS_DEBUG, "TLS: received P_CONTROL_=
SOFT_RESET_V1 s=3D%d sid=3D%s", i,
                  session_id_print(&sid,=
 &gc));
diff --git a/src/openvpn/ssl_common=2Eh b/src/openvpn/ssl_common=2E=
h
index fe333a3=2E=2E3736cc2 100644
--- a/src/openvpn/ssl_common=2Eh
+++ b/=
src/openvpn/ssl_common=2Eh
@@ -634,6 +634,13 @@
      */
     struct link_s=
ocket_actual to_link_addr;
 
+    /**
+     * This typically holds outgoing=
 packets from session or key state to
+     * avoid lifecycle issues when t=
hese are freed or moved before the
+     * packet is written to the link=2E=

+     */
+    struct buffer to_link_buf;
+
     int n_sessions; /**< Numbe=
r of sessions negotiated thus
                      *   far=2E */
     enum=
 multi_status multi_state;
diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openv=
pn/ssl_pkt=2Ec
index 80e365e=2E=2E2949b2e 100644
--- a/src/openvpn/ssl_pkt=
=2Ec
+++ b/src/openvpn/ssl_pkt=2Ec
@@ -169,10 +169,14 @@
 }
 
 void
-write_=
control_auth(struct tls_session *session, struct key_state *ks, struct buff=
er *buf,
-                   struct link_socket_actual **to_link_addr, int =
opcode, int max_ack,
-                   bool prepend_ack)
+write_control_a=
uth(struct tls_session *session, struct key_state *ks, const struct buffer =
*payload,
+                   struct buffer *out, struct link_socket_actual=
 **to_link_addr, int opcode,
+                   int max_ack, bool prepend_=
ack)
 {
+    /* Work on a copy so that tls_wrap_control can point it at ano=
ther
+     * buffer without modifying the caller's buffer */
+    struct bu=
ffer buf =3D *payload;
+
     ASSERT(ks->key_id >=3D 0 && ks->key_id <=3D P=
_KEY_ID_MASK);
     /* this writes the message id and ACK array, which only=
 these opcodes have */
     ASSERT(opcode_is_reliable_control(opcode));
@@ =
-188,14 +192,20 @@
     }
 
     ASSERT(link_socket_actual_defined(&ks->rem=
ote_addr));
-    ASSERT(reliable_ack_write(ks->rec_ack, ks->lru_acks, buf, =
&ks->session_id_remote, max_ack,
+    ASSERT(reliable_ack_write(ks->rec_ack=
, ks->lru_acks, &buf, &ks->session_id_remote, max_ack,
                    =
           prepend_ack));
 
     msg(D_TLS_DEBUG, "%s(): %s", __func__, pac=
ket_opcode_name(opcode));
 
-    tls_wrap_control(tls_session_get_tls_wrap(=
session, ks->key_id), header, buf,
+    tls_wrap_control(tls_session_get_tl=
s_wrap(session, ks->key_id), header, &buf,
                      &session->=
session_id);
 
+    /* buf points to memory owned by ks or session (the pay=
load
+     * buffer or the tls_wrap work buffer)=2E  Either can be freed be=
fore
+     * the packet is written to the link, so copy the packet to out=
=2E */
+    ASSERT(buf_init(out, buf=2Eoffset));
+    ASSERT(buf_copy(out, =
&buf));
+
     *to_link_addr =3D &ks->remote_addr;
 }
 
diff --git a/src/op=
envpn/ssl_pkt=2Eh b/src/openvpn/ssl_pkt=2Eh
index d5973691=2E=2E4390b3f 100=
644
--- a/src/openvpn/ssl_pkt=2Eh
+++ b/src/openvpn/ssl_pkt=2Eh
@@ -227,10 =
+227,29 @@
 bool check_session_hmac_and_pkt_id(struct tls_pre_decrypt_state=
 *state, const struct openvpn_sockaddr *from,
                             =
       const uint8_t *key, int handwindow, bool pkt_is_ack);
 
-/*
- * Writ=
e a control channel authentication record=2E
+/**
+ * Write a control chann=
el packet: add the ACKs, the opcode and session id
+ * header and the tls-a=
uth/tls-crypt wrapping to \c payload=2E
+ *
+ * @param session           th=
e TLS session the packet belongs to
+ * @param ks                the key st=
ate the packet belongs to
+ * @param payload           the packet payload=
=2E Its data is left
+ *                          unchanged, but the space =
around it in its
+ *                          buffer is used to build the p=
acket=2E
+ * @param out               buffer the finished packet is written=
 to, at
+ *                          the offset it was built at=2E It must =
be owned
+ *                          by the caller, not share memory with =
\c payload
+ *                          or the tls_wrap work buffers, and h=
ave room for
+ *                          the packet at that offset (a buff=
er of
+ *                          BUF_SIZE() of the session's frame does)=
=2E
+ * @param to_link_addr      set to the address the packet is sent to
+=
 * @param opcode            opcode of the packet
+ * @param max_ack        =
   maximum number of ACKs to add
+ * @param prepend_ack       add the ACKs =
in front of the payload instead
+ *                          of writing the=
m into it
  */
-void write_control_auth(struct tls_session *session, struct=
 key_state *ks, struct buffer *buf,
+void write_control_auth(struct tls_ses=
sion *session, struct key_state *ks,
+                        const struct =
buffer *payload, struct buffer *out,
                         struct link_s=
ocket_actual **to_link_addr, int opcode, int max_ack,
                     =
    bool prepend_ack);
 
diff --git a/tests/unit_tests/openvpn/test_pkt=2Ec=
 b/tests/unit_tests/openvpn/test_pkt=2Ec
index 2d95065=2E=2E9b12bdb 100644
=
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/openvpn/=
test_pkt=2Ec
@@ -898,6 +898,108 @@
     free_tas(&tas_server);
 }
 
+/* wri=
te_control_auth() writes the finished packet to the out buffer of the
+ * c=
aller, so the packet stays valid when the buffers of the session and key
+ =
* state are reused or freed before it is sent=2E */
+static void
+check_wri=
te_control_auth_out_buf(struct tls_wrap_ctx *wrap, struct tls_wrap_ctx *pee=
r_wrap)
+{
+    struct tls_options opt =3D { 0 };
+    opt=2Eserver =3D tru=
e;
+
+    struct tls_session session =3D { 0 };
+    session=2Eopt =3D &opt=
;
+    session=2Etls_wrap =3D *wrap;
+    session=2Esession_id =3D (struct =
session_id){ { 1, 2, 3, 4, 5, 6, 7, 8 } };
+
+    struct reliable_ack rec_a=
ck =3D { =2Elen =3D 1, =2Epacket_id =3D { 7 } };
+    struct reliable_ack l=
ru_acks =3D { 0 };
+    struct key_state ks =3D { 0 };
+    ks=2Erec_ack =
=3D &rec_ack;
+    ks=2Elru_acks =3D &lru_acks;
+    ks=2Esession_id_remote=
 =3D (struct session_id){ { 8, 7, 6, 5, 4, 3, 2, 1 } };
+    ks=2Eremote_ad=
dr=2Edest=2Eaddr=2Esa=2Esa_family =3D AF_INET;
+    ks=2Eremote_addr=2Edest=
=2Eaddr=2Ein4=2Esin_addr=2Es_addr =3D htonl(0x01020304);
+
+    const uint8=
_t data[] =3D "control channel payload";
+    struct buffer payload =3D all=
oc_buf(1600);
+    struct buffer out =3D alloc_buf(1600);
+
+    /* a contr=
ol packet with the ACK in front of its payload, as sent from
+     * the re=
liability layer, and a dedicated ACK packet */
+    for (int i =3D 0; i < 2=
; i++)
+    {
+        const bool dedicated_ack =3D (i =3D=3D 1);
+        =
const size_t len =3D dedicated_ack ? 0 : sizeof(data);
+
+        assert_tr=
ue(buf_init(&payload, 200));
+        assert_true(buf_write(&payload, data,=
 len));
+
+        struct link_socket_actual *to_link_addr =3D NULL;
+     =
   write_control_auth(&session, &ks, &payload, &out, &to_link_addr,
+      =
                     dedicated_ack ? P_ACK_V1 : P_CONTROL_V1, RELIABLE_ACK_=
SIZE,
+                           !dedicated_ack);
+
+        assert_ptr_eq=
ual(to_link_addr, &ks=2Eremote_addr);
+        assert_int_equal(BLEN(&paylo=
ad), len);
+        assert_memory_equal(BPTR(&payload), data, len);
+      =
  assert_true(BLENZ(&out) > len);
+
+        /* the packet is still intact =
after the session buffers are overwritten */
+        memset(payload=2Edata=
, 0x55, (size_t)payload=2Ecapacity);
+        if (session=2Etls_wrap=2Ework=
=2Edata)
+        {
+            memset(session=2Etls_wrap=2Ework=2Edata, 0=
x55, (size_t)session=2Etls_wrap=2Ework=2Ecapacity);
+        }
+
+        s=
truct link_socket_actual from =3D { 0 };
+        assert_true(read_control_=
auth(&out, peer_wrap, &from, &opt));
+
+        struct reliable_ack ack;
+ =
       struct session_id sid;
+        assert_true(reliable_ack_parse(&out,=
 &ack, &sid));
+        assert_int_equal(ack=2Elen, 1);
+        assert_int=
_equal(ack=2Epacket_id[0], 7);
+        assert_memory_equal(&sid, &ks=2Eses=
sion_id_remote, SID_SIZE);
+        assert_int_equal(BLEN(&out), len);
+   =
     assert_memory_equal(BPTR(&out), data, len);
+    }
+
+    free_buf(&ou=
t);
+    free_buf(&payload);
+}
+
+static void
+test_write_control_auth_out=
_buf(void **ut_state)
+{
+    now =3D 0x22446688;
+
+    struct tls_wrap_ct=
x none =3D { =2Emode =3D TLS_WRAP_NONE };
+    check_write_control_auth_out=
_buf(&none, &none);
+
+    struct tls_auth_standalone tas_client =3D init_t=
as_auth(KEY_DIRECTION_INVERSE);
+    struct tls_auth_standalone tas_server =
=3D init_tas_auth(KEY_DIRECTION_NORMAL);
+    packet_id_init(&tas_client=2E=
tls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    packet_id_init(&tas_=
server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    reset_packe=
t_id_send(&tas_client=2Etls_wrap=2Eopt=2Epacket_id=2Esend);
+    check_writ=
e_control_auth_out_buf(&tas_client=2Etls_wrap, &tas_server=2Etls_wrap);
+  =
  packet_id_free(&tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_=
free(&tas_server=2Etls_wrap=2Eopt=2Epacket_id);
+    free_tas(&tas_client);=

+    free_tas(&tas_server);
+
+    tas_client =3D init_tas_crypt(false);
+=
    tas_server =3D init_tas_crypt(true);
+    packet_id_init(&tas_client=2E=
tls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    packet_id_init(&tas_=
server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, "UNITTEST", 0);
+    reset_packe=
t_id_send(&tas_client=2Etls_wrap=2Eopt=2Epacket_id=2Esend);
+    check_writ=
e_control_auth_out_buf(&tas_client=2Etls_wrap, &tas_server=2Etls_wrap);
+  =
  packet_id_free(&tas_client=2Etls_wrap=2Eopt=2Epacket_id);
+    packet_id_=
free(&tas_server=2Etls_wrap=2Eopt=2Epacket_id);
+    free_tas(&tas_client);=

+    free_tas(&tas_server);
+}
+
 static void
 test_extract_control_messag=
e(void **ut_state)
 {
@@ -953,6 +1055,7 @@
         cmocka_unit_test(test_c=
ontrol_v2_standalone_plain),
         cmocka_unit_test(test_control_v2_stan=
dalone_tls_auth),
         cmocka_unit_test(test_control_v2_standalone_tls_=
crypt),
+        cmocka_unit_test(test_write_control_auth_out_buf),
       =
  cmocka_unit_test(test_extract_control_message),
         cmocka_unit_test=
(test_tlv_write_u16_wire_format),
         cmocka_unit_test(test_tlv_header=
_roundtrip),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2002?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
patchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3=
79c36e1557178d22d3ee27cd6ed51b5c3a2e793
Gerrit-Change-Number: 2002
Gerrit-P=
atchSet: 6
Gerrit-Owner: Alejandro <alepacheco99@gmail=2Ecom>
Gerrit-Review=
er: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
G=
errit-Reviewer: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Steffan Karger <s=
teffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--gNzmtuhc06w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #6</strong> to the change originally created by Alej=
andro=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?u=
sp=3Demail">View Change</a></p><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">Keep the outgoing control pack=
et in a buffer owned by tls_multi<br><br>tls_multi_process() returns the ou=
tgoing control packet in to_link=2E<br>Until now to_link pointed into memor=
y owned by a session or key state:<br>the reliable send buffer, ks-&gt;ack_=
write_buf, or the tls_wrap or<br>tls_wrap_reneg work buffer=2E  When that s=
ession or key state was freed<br>or reset before the packet was written to =
the link, to_link was left<br>pointing to freed memory=2E  This caused CVE-=
2023-46850, CVE-2026-40215,<br>CVE-2026-12996, CVE-2026-13117 and CVE-2026-=
84471=2E<br><br>The fixes so far added check_session_buf_not_used() and<br>=
check_keystate_buf_not_used(), which compare to_link against a list of<br>t=
he buffers of a session or key state before it is freed and drop the<br>pac=
ket on a match=2E  This only works as long as the list names every<br>buffe=
r a packet can end up in and every caller that frees a session or<br>key st=
ate passes to_link down: key_state_soft_reset() is called without<br>it fro=
m tls_pre_decrypt() and tls_session_soft_reset()=2E<br><br>Fix the ownershi=
p instead=2E  write_control_auth() now copies the<br>finished packet into a=
 buffer the caller owns, and tls_multi_process()<br>returns it in multi-&gt=
;to_link_buf, which lives as long as the tls_multi,<br>like multi-&gt;to_li=
nk_addr already does for the address=2E  Freeing or<br>moving sessions and =
key states no longer affects a pending packet, so<br>the checks and the to_=
link parameters of key_state_free(),<br>tls_session_free(), move_session(),=
 reset_session() and<br>key_state_soft_reset() are removed=2E  A packet tha=
t is pending when its<br>session is freed is now sent instead of dropped; t=
he peer handles it<br>like any late packet of that session=2E<br><br>The co=
py costs one memcpy of a control channel packet=2E  The new unit<br>test ch=
ecks that the packet written by write_control_auth() stays<br>intact and va=
lid after the buffers it was built from are overwritten,<br>with no wrappin=
g, tls-auth and tls-crypt=2E<br><br>Change-Id: I379c36e1557178d22d3ee27cd6e=
d51b5c3a2e793<br>Signed-off-by: Alejandro Pacheco &lt;alepacheco99@gmail=2E=
com&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002<br>M=
essage-Id: &lt;20261220094055=2E7017-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: =
https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/ms=
g42820=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
;<br>---<br>M src/openvpn/ssl=2Ec<br>M src/openvpn/ssl_common=2Eh<br>M src/=
openvpn/ssl_pkt=2Ec<br>M src/openvpn/ssl_pkt=2Eh<br>M tests/unit_tests/open=
vpn/test_pkt=2Ec<br>5 files changed, 177 insertions(+), 147 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/02/2002/6</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl=2Ec b/src/ope=
nvpn/ssl=2Ec</span><br><span>index 527d056=2E=2E86543e8 100644</span><br><s=
pan>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=2Ec</sp=
an><br><span>@@ -98,14 +98,6 @@</span><br><span> </span><br><span> #endif /=
* ifdef MEASURE_TLS_HANDSHAKE_STATS */</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-/* forward decleration since tls_process=
 needs this function prototype */</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-static void</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-check_session_buf_not_used(struct buffer *to_link, struct tls_session *se=
ssion);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-static void</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-check_keystate_buf_not_used(struct buffer *=
to_link, const struct key_state *ks);</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span> /**</span><br><span>  * Limit the reneg_bytes value when using=
 a small-block (&lt;128 bytes) cipher=2E</span><br><span>  *</span><br><spa=
n>@@ -918,15 +910,10 @@</span><br><span>  *                       cleaned u=
p=2E</span><br><span>  * @param clear        - Whether the memory allocated=
 for the \a ks object</span><br><span>  *                       should be o=
verwritten with 0s=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
 *</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @param to_link  =
    - if not NULL, check that the buffer does not contain</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">- *                       any pointer to=
 one of the internal structs of ks</span><br><span>  */</span><br><span> st=
atic void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-key_state_fr=
ee(struct key_state *ks, bool clear, struct buffer *to_link)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+key_state_free(struct key_state *k=
s, bool clear)</span><br><span> {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    check_keystate_buf_not_used(to_link, ks);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     ks-&gt;state =3D =
S_UNDEF;</span><br><span> </span><br><span>     key_state_ssl_free(&amp;ks-=
&gt;ks_ssl);</span><br><span>@@ -1075,14 +1062,10 @@</span><br><span>  *   =
                    object should be overwritten with 0s=2E This</span><br>=
<span>  *                       implicitly sets many states to 0/false,</sp=
an><br><span>  *                       e=2Eg=2E the validity of the keys in=
 the structure</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * @par=
am to_link      - if not NULL, check that the buffer does not contain</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">- *                       an=
y pointer to one of the internal structs of ks</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">- *</span><br><span>  */</span><br><span> static vo=
id</span><br><span style=3D"color: hsl(0, 100%, 40%);">-tls_session_free(st=
ruct tls_session *session, bool clear, struct buffer *to_link)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+tls_session_free(struct tls_sess=
ion *session, bool clear)</span><br><span> {</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    check_session_buf_not_used(to_link, session);</s=
pan><br><span>     tls_wrap_free(&amp;session-&gt;tls_wrap);</span><br><spa=
n>     tls_wrap_free(&amp;session-&gt;tls_wrap_reneg);</span><br><span> </s=
pan><br><span>@@ -1091,7 +1074,7 @@</span><br><span>         /* we don&#39;=
t need clear=3Dtrue for this call since</span><br><span>          * the str=
ucts are part of session and get cleared</span><br><span>          * as par=
t of session */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  key_state_free(&amp;session-&gt;key[i], false, to_link);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        key_state_free(&amp;session-=
&gt;key[i], false);</span><br><span>     }</span><br><span> </span><br><spa=
n>     free(session-&gt;common_name);</span><br><span>@@ -1110,16 +1093,14 =
@@</span><br><span> </span><br><span> </span><br><span> static void</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-move_session(struct tls_multi=
 *multi, int dest, int src, bool reinit_src,</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-             struct buffer *to_link)</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+move_session(struct tls_multi *mult=
i, int dest, int src, bool reinit_src)</span><br><span> {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-    check_session_buf_not_used(to_link,=
 &amp;multi-&gt;session[dest]);</span><br><span>     msg(D_TLS_DEBUG_LOW, &=
quot;TLS: move_session: dest=3D%s src=3D%s reinit_src=3D%d&quot;,</span><br=
><span>         session_index_name(dest), session_index_name(src), reinit_s=
rc);</span><br><span>     ASSERT(src !=3D dest);</span><br><span>     ASSER=
T(src &gt;=3D 0 &amp;&amp; src &lt; TM_SIZE);</span><br><span>     ASSERT(d=
est &gt;=3D 0 &amp;&amp; dest &lt; TM_SIZE);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    tls_session_free(&amp;multi-&gt;session[dest], f=
alse, to_link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
tls_session_free(&amp;multi-&gt;session[dest], false);</span><br><span>    =
 multi-&gt;session[dest] =3D multi-&gt;session[src];</span><br><span> </spa=
n><br><span>     if (reinit_src)</span><br><span>@@ -1135,9 +1116,9 @@</spa=
n><br><span> }</span><br><span> </span><br><span> static void</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-reset_session(struct tls_multi *mul=
ti, struct tls_session *session, struct buffer *to_link)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+reset_session(struct tls_multi *multi,=
 struct tls_session *session)</span><br><span> {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    tls_session_free(session, false, to_link);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tls_session_free(=
session, false);</span><br><span>     tls_session_init(multi, session);</sp=
an><br><span> }</span><br><span> </span><br><span>@@ -1211,6 +1192,8 @@</sp=
an><br><span> tls_multi_init_finalize(struct tls_multi *multi, int tls_mtu)=
</span><br><span> {</span><br><span>     tls_init_control_channel_frame_par=
ameters(&amp;multi-&gt;opt=2Eframe, tls_mtu);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    multi-&gt;to_link_buf =3D alloc_buf((size_t)B=
UF_SIZE(&amp;multi-&gt;opt=2Eframe));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span>     /* initialize the active and untrus=
ted sessions */</span><br><span> </span><br><span>     tls_session_init(mul=
ti, &amp;multi-&gt;session[TM_ACTIVE]);</span><br><span>@@ -1303,9 +1286,11=
 @@</span><br><span> </span><br><span>     for (int i =3D 0; i &lt; TM_SIZE=
; ++i)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        tls_session_free(&amp;multi-&gt;session[i], false, NULL);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        tls_session_f=
ree(&amp;multi-&gt;session[i], false);</span><br><span>     }</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free_buf(&a=
mp;multi-&gt;to_link_buf);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span>     if (clear)</span><br><span>     {</span><br><s=
pan>         secure_memzero(multi, sizeof(*multi));</span><br><span>@@ -183=
6,13 +1821,13 @@</span><br><span>  * active key=2E</span><br><span>  */</sp=
an><br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-key_state_soft_reset(struct tls_session *session, struct buffer *to_lin=
k)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+key_state_soft_re=
set(struct tls_session *session)</span><br><span> {</span><br><span>     st=
ruct key_state *ks =3D &amp;session-&gt;key[KS_PRIMARY];        /* primary =
key */</span><br><span>     struct key_state *ks_lame =3D &amp;session-&gt;=
key[KS_LAME_DUCK]; /* retiring key */</span><br><span> </span><br><span>   =
  ks-&gt;must_die =3D now + session-&gt;opt-&gt;transition_window;    /* re=
maining lifetime of old key */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    key_state_free(ks_lame, false, to_link);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    key_state_free(ks_lame, false);</span=
><br><span>     *ks_lame =3D *ks;</span><br><span> </span><br><span>     ke=
y_state_init(session, ks);</span><br><span>@@ -1853,7 +1838,7 @@</span><br>=
<span> void</span><br><span> tls_session_soft_reset(struct tls_multi *tls_m=
ulti)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    key_state_soft_reset(&amp;tls_multi-&gt;session[TM_ACTIVE], NULL);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    key_state_soft_re=
set(&amp;tls_multi-&gt;session[TM_ACTIVE]);</span><br><span> }</span><br><s=
pan> </span><br><span> /*</span><br><span>@@ -2947,18 +2932,15 @@</span><br=
><span> </span><br><span>         const struct buffer *buf =3D reliable_sen=
d(ks-&gt;send_reliable, &amp;opcode);</span><br><span>         ASSERT(buf);=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        struct buffer=
 b =3D *buf;</span><br><span>         INCR_SENT;</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        write_control_auth(ses=
sion, ks, &amp;b, to_link_addr, opcode, CONTROL_SEND_ACK_MAX, true);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        *to_link =3D b;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        write_control_au=
th(session, ks, buf, &amp;multi-&gt;to_link_buf, to_link_addr, opcode,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
   CONTROL_SEND_ACK_MAX, true);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        *to_link =3D multi-&gt;to_link_buf;</span><br><span>   =
      dmsg(D_TLS_DEBUG, &quot;Reliable -&gt; TCP/UDP&quot;);</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* This ch=
anged the state of the outgoing buffer=2E In order to avoid</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-         * running this function agai=
n/further and invalidating the key_state</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-         * buffer and accessing the buffer that is now i=
n to_link after it being</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-         * freed for a potential error, we shortcircuit exiting of the o=
uter</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         * proces=
s here=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 /* This changed the state of the outgoing buffer=2E Stop this</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+         * processing pass so th=
at the event loop can send the packet=2E */</span><br><span>         return=
 false;</span><br><span>     }</span><br><span> </span><br><span>@@ -3198,1=
3 +3180,13 @@</span><br><span>             session-&gt;opt-&gt;aead_usage_l=
imit,</span><br><span>             ks-&gt;crypto_options=2Ekey_ctx_bi=2Edec=
rypt=2Eplaintext_blocks + ks-&gt;n_packets,</span><br><span>             se=
ssion-&gt;opt-&gt;aead_usage_limit);</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        key_state_soft_reset(session, to_link);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        key_state_soft_reset(ses=
sion);</span><br><span>     }</span><br><span> </span><br><span>     /* Kil=
l lame duck key transition_window seconds after primary key negotiation */<=
/span><br><span>     if (lame_duck_must_die(session, wakeup))</span><br><sp=
an>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        key_=
state_free(ks_lame, true, to_link);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        key_state_free(ks_lame, true);</span><br><span>    =
     msg(D_TLS_DEBUG_LOW, &quot;TLS: tls_process: killed expiring key&quot;=
);</span><br><span>     }</span><br><span> </span><br><span>@@ -3253,8 +323=
5,9 @@</span><br><span>         {</span><br><span>             struct buffe=
r buf =3D ks-&gt;ack_write_buf;</span><br><span>             ASSERT(buf_ini=
t(&amp;buf, multi-&gt;opt=2Eframe=2Ebuf=2Eheadroom));</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            write_control_auth(session, ks,=
 &amp;buf, to_link_addr, P_ACK_V1, RELIABLE_ACK_SIZE, false);</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-            *to_link =3D buf;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            write_control=
_auth(session, ks, &amp;buf, &amp;multi-&gt;to_link_buf, to_link_addr, P_AC=
K_V1,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
                 RELIABLE_ACK_SIZE, false);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            *to_link =3D multi-&gt;to_link_buf;</sp=
an><br><span>             dmsg(D_TLS_DEBUG, &quot;Dedicated ACK -&gt; TCP/U=
DP&quot;);</span><br><span>         }</span><br><span>     }</span><br><spa=
n>@@ -3297,98 +3280,6 @@</span><br><span>     return false;</span><br><span=
> }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-check_keys=
tate_buf_not_used(struct buffer *to_link, const struct key_state *ks)</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    if (ks-&gt;state =3D=3D S_UNDEF || !to_link=
 || !to_link-&gt;data)</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    const uint8_t *dataptr =3D to_link-&gt;data;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    /* we don&#39;t expect send_reliable to be NULL =
when state is</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     * n=
ot S_UNDEF, but people have reported crashes nonetheless,</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-     * therefore we better catch this e=
vent, report and exit=2E</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-     */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (!ks=
-&gt;send_reliable)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_FATA=
L,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            &quot;E=
RROR: ks=2Esend_reliable (key-id %d), is NULL &quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            &quot;while key state is %s=2E =
Exiting=2E&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        ks-&gt;key_id, state_name(ks-&gt;state));</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (=
int j =3D 0; j &lt; ks-&gt;send_reliable-&gt;size; j++)</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        if (ks-&gt;send_reliable-&gt;array[j]=2Ebuf=2Edat=
a =3D=3D dataptr)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(=
M_INFO,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
  &quot;Warning buffer of freed TLS session is still in&quot;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                &quot; use (key-id =
%d, ks=2Esend_reliable-&gt;array[%d])&quot;,</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-                ks-&gt;key_id, j);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-            goto used;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    if (ks-&gt;ack_write_buf=2Eda=
ta =3D=3D dataptr)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO,=
 &quot;Warning buffer of freed TLS session is still in use &quot;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    &quot;(ks=
=2Eack_write_buf, key-id %d)&quot;,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-            ks-&gt;key_id);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       goto used;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-used:</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    to_link-&gt;len =3D 0;</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    to_link-&gt;data =3D 0;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-/**</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">- * This is a safe guard function to doub=
le check that a buffer from a session is</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">- * not used in a session to avoid a use after free=2E</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">- *</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">- * @param to_link</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">- * @param session</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-chec=
k_session_buf_not_used(struct buffer *to_link, struct tls_session *session)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    if (!to_link || !to_link-&gt;data)</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-        return;</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-    const uint8_t *dataptr =3D to_link-&gt;data;</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    /* Checks buffers in tls_wrap */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    if (session-&gt;tls_wrap=2Ework=2Edat=
a =3D=3D dataptr)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_INFO, =
&quot;Warning buffer of freed TLS session is &quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    &quot;still in use (tls=
_wrap=2Ework=2Edata)&quot;);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        goto used;</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (sess=
ion-&gt;tls_wrap_reneg=2Ework=2Edata =3D=3D dataptr)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        msg(M_INFO, &quot;Warning buffer of freed TLS sessi=
on is &quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
           &quot;still in use (tls_wrap_reneg=2Ework=2Edata)&quot;);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-        goto used;</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    for (int i =3D 0; i &lt; KS_SIZE; i++)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        const struct key_state *ks =3D &amp;session-&gt;key[i];=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        check_keystat=
e_buf_not_used(to_link, ks);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    retur=
n;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-used:</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    to_link-&gt;len =3D 0;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    to_link-&gt;data =3D 0;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    /* for debugging, you can add an ASSERT=
(0); here to trigger an abort */</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-}</span><br><span> /*</span><br><span>  * Called by the top-leve=
l event loop=2E</span><br><span>  *</span><br><span>@@ -3477,11 +3368,11 @@=
</span><br><span>                 if (i =3D=3D TM_ACTIVE &amp;&amp; ks_lame=
-&gt;state &gt;=3D S_GENERATED_KEYS</span><br><span>                     &a=
mp;&amp; !multi-&gt;opt=2Esingle_session)</span><br><span>                 =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    =
move_session(multi, TM_LAME_DUCK, TM_ACTIVE, true, to_link);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                    move_session(m=
ulti, TM_LAME_DUCK, TM_ACTIVE, true);</span><br><span>                 }</s=
pan><br><span>                 else</span><br><span>                 {</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                    reset_=
session(multi, session, to_link);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                    reset_session(multi, session);</span><br>=
<span>                 }</span><br><span>             }</span><br><span>   =
      }</span><br><span>@@ -3543,7 +3434,7 @@</span><br><span>      */</spa=
n><br><span>     if (lame_duck_must_die(&amp;multi-&gt;session[TM_LAME_DUCK=
], wakeup))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-        tls_session_free(&amp;multi-&gt;session[TM_LAME_DUCK],=
 true, to_link);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     tls_session_free(&amp;multi-&gt;session[TM_LAME_DUCK], true);</span><b=
r><span>         msg(D_TLS_DEBUG_LOW, &quot;TLS: tls_multi_process: killed =
expiring key&quot;);</span><br><span>     }</span><br><span> </span><br><sp=
an>@@ -3558,7 +3449,7 @@</span><br><span>      */</span><br><span>     if (=
TLS_AUTHENTICATED(multi, &amp;multi-&gt;session[TM_INITIAL]=2Ekey[KS_PRIMAR=
Y]))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-        move_session(multi, TM_ACTIVE, TM_INITIAL, true, to_link);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        move_session(m=
ulti, TM_ACTIVE, TM_INITIAL, true);</span><br><span>         tas =3D tls_au=
thentication_status(multi);</span><br><span>         msg(D_TLS_DEBUG_LOW,</=
span><br><span>             &quot;TLS: tls_multi_process: initial untrusted=
 &quot;</span><br><span>@@ -4054,7 +3945,7 @@</span><br><span>             =
    goto done;</span><br><span>             }</span><br><span> </span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            key_state_soft_reset(=
session, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        key_state_soft_reset(session);</span><br><span> </span><br><span>  =
           dmsg(D_TLS_DEBUG, &quot;TLS: received P_CONTROL_SOFT_RESET_V1 s=
=3D%d sid=3D%s&quot;, i,</span><br><span>                  session_id_print=
(&amp;sid, &amp;gc));</span><br><span>diff --git a/src/openvpn/ssl_common=
=2Eh b/src/openvpn/ssl_common=2Eh</span><br><span>index fe333a3=2E=2E3736cc=
2 100644</span><br><span>--- a/src/openvpn/ssl_common=2Eh</span><br><span>+=
++ b/src/openvpn/ssl_common=2Eh</span><br><span>@@ -634,6 +634,13 @@</span>=
<br><span>      */</span><br><span>     struct link_socket_actual to_link_a=
ddr;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    /**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * Th=
is typically holds outgoing packets from session or key state to</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+     * avoid lifecycle issues =
when these are freed or moved before the</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * packet is written to the link=2E</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     */</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct buffer to_link_buf;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     int n_session=
s; /**&lt; Number of sessions negotiated thus</span><br><span>             =
         *   far=2E */</span><br><span>     enum multi_status multi_state;<=
/span><br><span>diff --git a/src/openvpn/ssl_pkt=2Ec b/src/openvpn/ssl_pkt=
=2Ec</span><br><span>index 80e365e=2E=2E2949b2e 100644</span><br><span>--- =
a/src/openvpn/ssl_pkt=2Ec</span><br><span>+++ b/src/openvpn/ssl_pkt=2Ec</sp=
an><br><span>@@ -169,10 +169,14 @@</span><br><span> }</span><br><span> </sp=
an><br><span> void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-wri=
te_control_auth(struct tls_session *session, struct key_state *ks, struct b=
uffer *buf,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
         struct link_socket_actual **to_link_addr, int opcode, int max_ack,=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                   bo=
ol prepend_ack)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+writ=
e_control_auth(struct tls_session *session, struct key_state *ks, const str=
uct buffer *payload,</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                   struct buffer *out, struct link_socket_actual **to_link=
_addr, int opcode,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                  int max_ack, bool prepend_ack)</span><br><span> {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Work on a copy so th=
at tls_wrap_control can point it at another</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+     * buffer without modifying the caller&#39;s bu=
ffer */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct b=
uffer buf =3D *payload;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span>     ASSERT(ks-&gt;key_id &gt;=3D 0 &amp;&amp; ks-&gt;=
key_id &lt;=3D P_KEY_ID_MASK);</span><br><span>     /* this writes the mess=
age id and ACK array, which only these opcodes have */</span><br><span>    =
 ASSERT(opcode_is_reliable_control(opcode));</span><br><span>@@ -188,14 +19=
2,20 @@</span><br><span>     }</span><br><span> </span><br><span>     ASSER=
T(link_socket_actual_defined(&amp;ks-&gt;remote_addr));</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    ASSERT(reliable_ack_write(ks-&gt;rec_=
ack, ks-&gt;lru_acks, buf, &amp;ks-&gt;session_id_remote, max_ack,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(reliable_ack_writ=
e(ks-&gt;rec_ack, ks-&gt;lru_acks, &amp;buf, &amp;ks-&gt;session_id_remote,=
 max_ack,</span><br><span>                               prepend_ack));</sp=
an><br><span> </span><br><span>     msg(D_TLS_DEBUG, &quot;%s(): %s&quot;, =
__func__, packet_opcode_name(opcode));</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    tls_wrap_control(tls_session_get_tls=
_wrap(session, ks-&gt;key_id), header, buf,</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    tls_wrap_control(tls_session_get_tls_wrap(sessi=
on, ks-&gt;key_id), header, &amp;buf,</span><br><span>                     =
 &amp;session-&gt;session_id);</span><br><span> </span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    /* buf points to memory owned by ks or ses=
sion (the payload</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   * buffer or the tls_wrap work buffer)=2E  Either can be freed before</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the packet is wr=
itten to the link, so copy the packet to out=2E */</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    ASSERT(buf_init(out, buf=2Eoffset));</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(buf_copy(out=
, &amp;buf));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span>     *to_link_addr =3D &amp;ks-&gt;remote_addr;</span><br><span>=
 }</span><br><span> </span><br><span>diff --git a/src/openvpn/ssl_pkt=2Eh b=
/src/openvpn/ssl_pkt=2Eh</span><br><span>index d5973691=2E=2E4390b3f 100644=
</span><br><span>--- a/src/openvpn/ssl_pkt=2Eh</span><br><span>+++ b/src/op=
envpn/ssl_pkt=2Eh</span><br><span>@@ -227,10 +227,29 @@</span><br><span> bo=
ol check_session_hmac_and_pkt_id(struct tls_pre_decrypt_state *state, const=
 struct openvpn_sockaddr *from,</span><br><span>                           =
         const uint8_t *key, int handwindow, bool pkt_is_ack);</span><br><s=
pan> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-/*</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">- * Write a control channel authenti=
cation record=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/**=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Write a control =
channel packet: add the ACKs, the opcode and session id</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * header and the tls-auth/tls-crypt wr=
apping to \c payload=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param ses=
sion           the TLS session the packet belongs to</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @param ks                the key state=
 the packet belongs to</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+ * @param payload           the packet payload=2E Its data is left</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *                       =
   unchanged, but the space around it in its</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+ *                          buffer is used to buil=
d the packet=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @=
param out               buffer the finished packet is written to, at</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *                        =
  the offset it was built at=2E It must be owned</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *                          by the caller, not=
 share memory with \c payload</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ *                          or the tls_wrap work buffers, and hav=
e room for</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *       =
                   the packet at that offset (a buffer of</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ *                          BUF_SIZE(=
) of the session&#39;s frame does)=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * @param to_link_addr      set to the address the packet=
 is sent to</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @para=
m opcode            opcode of the packet</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * @param max_ack           maximum number of ACKs to =
add</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param prepen=
d_ack       add the ACKs in front of the payload instead</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ *                          of writing=
 them into it</span><br><span>  */</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-void write_control_auth(struct tls_session *session, struct ke=
y_state *ks, struct buffer *buf,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+void write_control_auth(struct tls_session *session, struct ke=
y_state *ks,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
                 const struct buffer *payload, struct buffer *out,</span><b=
r><span>                         struct link_socket_actual **to_link_addr, =
int opcode, int max_ack,</span><br><span>                         bool prep=
end_ack);</span><br><span> </span><br><span>diff --git a/tests/unit_tests/o=
penvpn/test_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span=
>index 2d95065=2E=2E9b12bdb 100644</span><br><span>--- a/tests/unit_tests/o=
penvpn/test_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=
=2Ec</span><br><span>@@ -898,6 +898,108 @@</span><br><span>     free_tas(&a=
mp;tas_server);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* write_control_auth() writes the finish=
ed packet to the out buffer of the</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ * caller, so the packet stays valid when the buffers of the=
 session and key</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
state are reused or freed before it is sent=2E */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+check_write_control_auth_out_buf(struct tls_wrap_ctx =
*wrap, struct tls_wrap_ctx *peer_wrap)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    struct tls_options opt =3D { 0 };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    opt=2Eserver =3D true;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct tls_session session =3D { 0 };</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    session=2Eopt =3D &amp;opt;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    session=2Etls_wrap =3D *wrap;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    session=2Esessio=
n_id =3D (struct session_id){ { 1, 2, 3, 4, 5, 6, 7, 8 } };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    struct reliable_ack rec_ack =3D { =2Elen =3D 1, =
=2Epacket_id =3D { 7 } };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    struct reliable_ack lru_acks =3D { 0 };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct key_state ks =3D { 0 };</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    ks=2Erec_ack =3D &amp;rec_=
ack;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ks=2Elru_ac=
ks =3D &amp;lru_acks;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    ks=2Esession_id_remote =3D (struct session_id){ { 8, 7, 6, 5, 4, 3, 2=
, 1 } };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ks=2Ere=
mote_addr=2Edest=2Eaddr=2Esa=2Esa_family =3D AF_INET;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    ks=2Eremote_addr=2Edest=2Eaddr=2Ein4=
=2Esin_addr=2Es_addr =3D htonl(0x01020304);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    const uint8_t data[] =3D &quot;control channel payload&quot;;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer payloa=
d =3D alloc_buf(1600);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    struct buffer out =3D alloc_buf(1600);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    /* a control packet with the ACK in front of its payload, as sen=
t from</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * the re=
liability layer, and a dedicated ACK packet */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; 2; i++)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        const bool dedicated_ack =3D (i =3D=
=3D 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cons=
t size_t len =3D dedicated_ack ? 0 : sizeof(data);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        assert_true(buf_init(&amp;payload, 200));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        assert_true(buf_write(&am=
p;payload, data, len));</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        struct =
link_socket_actual *to_link_addr =3D NULL;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        write_control_auth(&amp;session, &amp;ks, &a=
mp;payload, &amp;out, &amp;to_link_addr,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                           dedicated_ack ? P_ACK_V1 : =
P_CONTROL_V1, RELIABLE_ACK_SIZE,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                           !dedicated_ack);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        assert_ptr_equal(to_link_addr, &amp;ks=2Eremote_a=
ddr);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert=
_int_equal(BLEN(&amp;payload), len);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        assert_memory_equal(BPTR(&amp;payload), data, len)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_tru=
e(BLENZ(&amp;out) &gt; len);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /*=
 the packet is still intact after the session buffers are overwritten */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        memset(payload=
=2Edata, 0x55, (size_t)payload=2Ecapacity);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        if (session=2Etls_wrap=2Ework=2Edata)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            memset(session=2Etls_wr=
ap=2Ework=2Edata, 0x55, (size_t)session=2Etls_wrap=2Ework=2Ecapacity);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        struct link_socket_actual from =3D { 0 };</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_true(rea=
d_control_auth(&amp;out, peer_wrap, &amp;from, &amp;opt));</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        struct reliable_ack ack;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        struct session_id sid;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        assert_true(reliable_a=
ck_parse(&amp;out, &amp;ack, &amp;sid));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        assert_int_equal(ack=2Elen, 1);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(ack=2Epac=
ket_id[0], 7);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   assert_memory_equal(&amp;sid, &amp;ks=2Esession_id_remote, SID_SIZE);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int_equ=
al(BLEN(&amp;out), len);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        assert_memory_equal(BPTR(&amp;out), data, len);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    free_buf(&amp;out);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    free_buf(&amp;payload);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+test_write_control_auth_o=
ut_buf(void **ut_state)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    now =3D 0x=
22446688;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_wrap_ctx none =
=3D { =2Emode =3D TLS_WRAP_NONE };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    check_write_control_auth_out_buf(&amp;none, &amp;none);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_clie=
nt =3D init_tas_auth(KEY_DIRECTION_INVERSE);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct tls_auth_standalone tas_server =3D init=
_tas_auth(KEY_DIRECTION_NORMAL);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    packet_id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_i=
d, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    packet_id_init(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket=
_id, 5, 5, &quot;UNITTEST&quot;, 0);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    reset_packet_id_send(&amp;tas_client=2Etls_wrap=2Eopt=
=2Epacket_id=2Esend);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    check_write_control_auth_out_buf(&amp;tas_client=2Etls_wrap, &amp;tas=
_server=2Etls_wrap);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    packet_id_free(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;tas_=
server=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    free_tas(&amp;tas_client);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    free_tas(&amp;tas_server);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    tas_client =3D init_tas_crypt(false);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    tas_server =3D init_tas_cryp=
t(true);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_=
id_init(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTEST&=
quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    packe=
t_id_init(&amp;tas_server=2Etls_wrap=2Eopt=2Epacket_id, 5, 5, &quot;UNITTES=
T&quot;, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    res=
et_packet_id_send(&amp;tas_client=2Etls_wrap=2Eopt=2Epacket_id=2Esend);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_write_control=
_auth_out_buf(&amp;tas_client=2Etls_wrap, &amp;tas_server=2Etls_wrap);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    packet_id_free(&amp;=
tas_client=2Etls_wrap=2Eopt=2Epacket_id);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    packet_id_free(&amp;tas_server=2Etls_wrap=2Eopt=
=2Epacket_id);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    f=
ree_tas(&amp;tas_client);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    free_tas(&amp;tas_server);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> static void</span><br><span> test_extract_control_message(=
void **ut_state)</span><br><span> {</span><br><span>@@ -953,6 +1055,7 @@</s=
pan><br><span>         cmocka_unit_test(test_control_v2_standalone_plain),<=
/span><br><span>         cmocka_unit_test(test_control_v2_standalone_tls_au=
th),</span><br><span>         cmocka_unit_test(test_control_v2_standalone_t=
ls_crypt),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        c=
mocka_unit_test(test_write_control_auth_out_buf),</span><br><span>         =
cmocka_unit_test(test_extract_control_message),</span><br><span>         cm=
ocka_unit_test(test_tlv_write_u16_wire_format),</span><br><span>         cm=
ocka_unit_test(test_tlv_header_roundtrip),</span><br></pre><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail">c=
hange 2002</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2002 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-Owner: Alej=
andro &lt;alepacheco99@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Lev Stipakov &lt;lstipakov@g=
mail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--gNzmtuhc06w=--


--===============2459123156819170553==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2459123156819170553==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2459123156819170553==--

