Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE6A606A325
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DfVFrrQU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jet51Vu3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ce8Aeq5X;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OmUYc+rU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6gRpvHztjYzDj1T9myV07PPDVv1q5ZpUS7K7aztM6u4=; b=DfVFrrQUeasLNrvGffvYBImuO5
	6u8A2czyxpGSYhpAKYVVDf4SAC6TA/GzWjq10YoN3NOo/eiLYwsw+6xM7ajtBukfwkBWlTdd+QzTz
	tNvk406OSjYb2+yL2vd4cteebvvn9ybaMgJVPaEuOW7hSz9bndbGcHwW1Sv/qFXpbr0E=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc0kp-0000000043q-0Zfy;
	Fri, 11 Dec 2026 13:33:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc0kn-0000000043h-1yWS
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:33:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Ji9VOuqTzuYCZ80FfDl8WHsFOJMRnd/xL7lvWXYU7g=; b=jet51Vu3n8IgZle+NfIjpJjDv5
 gibn0A9I6paOotYfbXEy5TUofBfDFZH5kQDgNuzhDU2v5V2Sk/tkUoU0h2CrBI/kDHNUNkenVpnzD
 aSkPArqt1z9HuY7AVtSNL6UqtLdSL5r/Cqqqao2mf+Z4zElgV/4QvhdC7dbHjtn+5/XI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0Ji9VOuqTzuYCZ80FfDl8WHsFOJMRnd/xL7lvWXYU7g=; b=Ce8Aeq5XBXjCik5BoYtKRRXcvR
 REoSEBOyfMp5Y83hZn8Ppnj7o+uI/rafWWPx49QoZjyzJmvFaObeafA71ckClwOMyZZnF4k71FtKb
 5w48yMB2F+oyppYgNgyfGTwqsxtWl4G4HiUx4A5aVXIJlyAFRKmcqN4xLZ5wcb7db9pw=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0kj-000000008Cm-1rRm for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:33:41 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so582799f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 05:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796996011; x=1797600811; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0Ji9VOuqTzuYCZ80FfDl8WHsFOJMRnd/xL7lvWXYU7g=;
 b=OmUYc+rUIOJNaJIzxEkP6mi0UOO5838sv+NtXb4/AxotNCUCISpuhYDtYaT0kOMbpT
 cCmX0PKHjFRNT/KpPcYoFKbOmbjmln/IabEzDDHHzt9VNkn5ScPXC+5dScmhhpEhuE21
 B9fPkblmHvpLZFkkQJk9K1Dwo788b+I6RaAK5Gh2m2/ECedWywkpRxyB/31ifr+CbJNI
 fkEyZ7kbO2zidwEzAPLtAr9tHi/ZVDReIkQw1WK4Yf7jepp6Sg4CI0C5Ebmbl+uX8Atq
 PJrcwKLsqRsnSbzdixkNchYF6B1ebUmAwgHZwJgi0jzdq7G/qRiIThMGWQNiiTYmjROr
 9HEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996011; x=1797600811;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=0Ji9VOuqTzuYCZ80FfDl8WHsFOJMRnd/xL7lvWXYU7g=;
 b=JuQWBur+zDOtpE6jbqVE475g+a34zFLT0lY7i7QqyN1iCwkTELFZFikCoxq7lxHa3G
 t3aoUkxUOI0qXoCF7eB6ym8NhElFdPfU4BarseebqQs2bTkhI3C5XcAEQMb6NLLjgaGM
 R6PLWKkAG1RgGWFifnVyjSd6NYaEpK7ZlhS4II2kbJO5Ix6wXD7MyZdKC+B6mvZ543Hp
 b1EInvG1j9cYqVJ/omnaMrIkNo3Ywf67Y6TMPWDA3imT9goZzWS3Hu4Fv7zFiEnjsBN+
 soma8DuqBnszMgBFeYfL+RI4zsyOgiPFAEiTt5slR66gsA6d64vY0xgBdMrn/3lYm7j7
 wnwQ==
X-Gm-Message-State: AB4q+uHijY3Uje5fSGsdna1ybWoXJlkdIY/TpZO0pLGlOtGq0oHGb7Q8
 4bnRb7VACh75ly6KXa6HeyqqoZj3rnmfs4Odu98RQRlgHpey2bNcmZ5Absa8BvFUVKg0082xwv8
 RFTfwBH7ogqS41mNLaGd0cF2SIiFPYQXKZ8SjKk+9blq6b9QetmGHjGpB86dDuzLd78lo
X-Gm-Gg: AZFdTZcCOWtykmJc+nY8pjLjAY2g7UFrbaxg6J8TKVf9sdvhCajDf2wVQEiddOlLsT1
 IMCDztqKobUH2tjOLd6mgmQ0XvinOSJneNZCm7aaqsq74COf2tG3YiRoK0ISRG2zl0Wbb4LfAek
 eff6iYEFguMKWgoGu8sgp4EZyAC5HOvyi9ipODa8ckHVc+30tvyB6gOxJJkUomCeT0FGP9yu/OO
 61GDpzoa9eteDE0sj3vsgUXf2SoBRMDwrhp0kCdxDWZrTW8b4ceFJo1BKKHVz0ZvToe9vIWAfJ8
 odel29LkqlEtDxhauvPJ0bgVuYGXegwiOx8V6GOUZ6n0X0klsx15gtsbCFaXU90n73KWXGeNUbN
 pPPEk2vD/nZD5l3o1Cm7xWgu/dbc7W9u45EFo8GJGq1EgLNRPFB1897sbrp/IOXXHepSmxo+TH7
 6SKuBpl2shouCrg8IIeWIFMYnKDeFcrcqHnh2hJsxxsAgYMngkBjd/bTBSfEAfFamhz052eicit
 jQire/PJIPrL9OLHY2D3trhpKRn2AfD703JPP4z1rhWb5wtePbXuuKrh1Ww6huVpu4kIIdNFYnj
 NxXggkhSZ4jG8sfYtA2gNWnFaHxSwAZExakD8zTp873E5g3dugwz+qppWAGqVNjQbmehAaXTxlY
 GMy/ATeeyOUSV4tNM0SC783ZomG9xCeU88EBeQmZ3qb/Fht4NO8H8jIxRyfLaNTZdGSMoxJmxae
 N0enoqQFsSMfMOHUcpjU7w72Dj2LPG/WDNgKL3
X-Received: by 2002:a05:6000:45d3:b0:48e:7e1f:8cee with SMTP id
 ffacd0b85a97d-4e33cca0edcmr2877600f8f.12.1796996010526; 
 Fri, 11 Dec 2026 05:33:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b1e65sm5767894f8f.17.2026.12.11.05.33.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:33:30 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 13:33:26 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
X-Gerrit-Change-Number: 2419
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2419?usp=email>
X-Gerrit-Commit: c24fc2b3448293662b706901cc87ebd831a1e9d5
In-Reply-To: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
References: <gerrit.1796940890000.I0b6b511695ffe5064f97bb736ed998e2d2e342af@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwYjZiNTExNjk1ZmZlNTA2NGY5N2JiNzM2ZWQ5OThlMmQyZTM0MmFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <68220b02bb739cb3d86534b21c8c9c148ee33d20-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc0kj-000000008Cm-1rRm
Subject: [Openvpn-devel] [S] Change in openvpn[master]: platform: Fix
 various sign conversion warnings
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8974532682848725374=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8974532682848725374==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vgTnk+fom+4="; charset=UTF-8

--vgTnk+fom+4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2419?usp=3Demail

to look at the new patch set (#2)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: platform: Fix various sign conversion warnin=
gs
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

platform: =
Fix various sign conversion warnings

- Fix flags type in platform_gen_path=

- Fix mode type for platform_open
- Explictly cast timeval members in
  pl=
atform_sleep_milliseconds

Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e3=
42af
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/o=
penvpn/platform=2Ec
M src/openvpn/platform=2Eh
2 files changed, 16 insertio=
ns(+), 17 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/19/2419/2

diff --git a/src/openvpn/platform=2Ec b/src/ope=
nvpn/platform=2Ec
index e10161f=2E=2Ee76be7b 100644
--- a/src/openvpn/platf=
orm=2Ec
+++ b/src/openvpn/platform=2Ec
@@ -33,6 +33,7 @@
 #include "crypto=
=2Eh"
 #include "error=2Eh"
 #include "misc=2Eh"
+#include "otime=2Eh"
 #in=
clude "win32=2Eh"
 
 #include "memdbg=2Eh"
@@ -76,11 +77,6 @@
 
 /* Get/Set=
 UID of process */
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma =
GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#e=
ndif
-
 bool
 platform_user_get(const char *username, struct platform_state=
_user *state)
 {
@@ -481,8 +477,8 @@
     Sleep(n);
 #else
     struct time=
val tv;
-    tv=2Etv_sec =3D n / 1000;
-    tv=2Etv_usec =3D (n % 1000) * 1=
000;
+    tv=2Etv_sec =3D (tv_sec_t)(n / 1000);
+    tv=2Etv_usec =3D (tv_u=
sec_t)((n % 1000) * 1000);
     select(0, NULL, NULL, NULL, &tv);
 #endif
 =
}
@@ -515,7 +511,7 @@
 }
 
 int
-platform_open(const char *path, int flags,=
 int mode)
+platform_open(const char *path, int flags, platform_mode_t mode=
)
 {
 #ifdef _WIN32
     struct gc_arena gc =3D gc_new();
@@ -622,11 +618,1=
3 @@
 platform_gen_path(const char *directory, const char *filename, struct=
 gc_arena *gc)
 {
 #ifdef _WIN32
-    const int CC_PATH_RESERVED =3D CC_LES=
S_THAN | CC_GREATER_THAN | CC_COLON | CC_DOUBLE_QUOTE
-                    =
             | CC_SLASH | CC_BACKSLASH | CC_PIPE | CC_QUESTION_MARK
-      =
                           | CC_ASTERISK;
+    const unsigned int CC_PATH_R=
ESERVED =3D CC_LESS_THAN | CC_GREATER_THAN
+                               =
           | CC_COLON | CC_DOUBLE_QUOTE
+                                  =
        | CC_SLASH | CC_BACKSLASH
+                                        =
  | CC_PIPE | CC_QUESTION_MARK
+                                          |=
 CC_ASTERISK;
 #else
-    const int CC_PATH_RESERVED =3D CC_SLASH;
+    con=
st unsigned int CC_PATH_RESERVED =3D CC_SLASH;
 #endif
 
     if (!gc)
@@ -=
663,10 +661,6 @@
     }
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-=
#pragma GCC diagnostic pop
-#endif
-
 bool
 platform_absolute_pathname(cons=
t char *pathname)
 {
diff --git a/src/openvpn/platform=2Eh b/src/openvpn/pl=
atform=2Eh
index 784427bb=2E=2E223fb4c 100644
--- a/src/openvpn/platform=2E=
h
+++ b/src/openvpn/platform=2Eh
@@ -112,7 +112,12 @@
 
 FILE *platform_fop=
en(const char *path, const char *mode);
 
-int platform_open(const char *pa=
th, int flags, int mode);
+#ifdef _WIN32
+typedef int platform_mode_t;
+#el=
se
+typedef mode_t platform_mode_t;
+#endif
+int platform_open(const char *=
path, int flags, platform_mode_t mode);
 
 #ifdef _WIN32
 typedef struct _s=
tat platform_stat_t;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2419?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af
Gerrit-Change-Number: 2419
=
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--vgTnk+fom+4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/241=
9?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">pla=
tform: Fix various sign conversion warnings<br><br>- Fix flags type in plat=
form_gen_path<br>- Fix mode type for platform_open<br>- Explictly cast time=
val members in<br>  platform_sleep_milliseconds<br><br>Change-Id: I0b6b5116=
95ffe5064f97bb736ed998e2d2e342af<br>Signed-off-by: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/platform=2Ec<br>M src/ope=
nvpn/platform=2Eh<br>2 files changed, 16 insertions(+), 17 deletions(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/19/2419/2</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/src/openvpn/platform=2Ec b/src=
/openvpn/platform=2Ec</span><br><span>index e10161f=2E=2Ee76be7b 100644</sp=
an><br><span>--- a/src/openvpn/platform=2Ec</span><br><span>+++ b/src/openv=
pn/platform=2Ec</span><br><span>@@ -33,6 +33,7 @@</span><br><span> #include=
 &quot;crypto=2Eh&quot;</span><br><span> #include &quot;error=2Eh&quot;</sp=
an><br><span> #include &quot;misc=2Eh&quot;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#include &quot;otime=2Eh&quot;</span><br><span> #in=
clude &quot;win32=2Eh&quot;</span><br><span> </span><br><span> #include &qu=
ot;memdbg=2Eh&quot;</span><br><span>@@ -76,11 +77,6 @@</span><br><span> </s=
pan><br><span> /* Get/Set UID of process */</span><br><span> </span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__=
clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC d=
iagnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma=
 GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> bool</span><br><span> platform_user_get(=
const char *username, struct platform_state_user *state)</span><br><span> {=
</span><br><span>@@ -481,8 +477,8 @@</span><br><span>     Sleep(n);</span><=
br><span> #else</span><br><span>     struct timeval tv;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    tv=2Etv_sec =3D n / 1000;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    tv=2Etv_usec =3D (n % 1000) *=
 1000;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    tv=2Etv_s=
ec =3D (tv_sec_t)(n / 1000);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    tv=2Etv_usec =3D (tv_usec_t)((n % 1000) * 1000);</span><br><sp=
an>     select(0, NULL, NULL, NULL, &amp;tv);</span><br><span> #endif</span=
><br><span> }</span><br><span>@@ -515,7 +511,7 @@</span><br><span> }</span>=
<br><span> </span><br><span> int</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-platform_open(const char *path, int flags, int mode)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+platform_open(const char *path,=
 int flags, platform_mode_t mode)</span><br><span> {</span><br><span> #ifde=
f _WIN32</span><br><span>     struct gc_arena gc =3D gc_new();</span><br><s=
pan>@@ -622,11 +618,13 @@</span><br><span> platform_gen_path(const char *di=
rectory, const char *filename, struct gc_arena *gc)</span><br><span> {</spa=
n><br><span> #ifdef _WIN32</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    const int CC_PATH_RESERVED =3D CC_LESS_THAN | CC_GREATER_THAN | CC=
_COLON | CC_DOUBLE_QUOTE</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                                 | CC_SLASH | CC_BACKSLASH | CC_PIPE | C=
C_QUESTION_MARK</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
                           | CC_ASTERISK;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const unsigned int CC_PATH_RESERVED =3D CC_LESS_T=
HAN | CC_GREATER_THAN</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                          | CC_COLON | CC_DOUBLE_QUOTE</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
                    | CC_SLASH | CC_BACKSLASH</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+                                          | CC_PI=
PE | CC_QUESTION_MARK</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                                          | CC_ASTERISK;</span><br><span>=
 #else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const int C=
C_PATH_RESERVED =3D CC_SLASH;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    const unsigned int CC_PATH_RESERVED =3D CC_SLASH;</span><br><=
span> #endif</span><br><span> </span><br><span>     if (!gc)</span><br><spa=
n>@@ -663,10 +661,6 @@</span><br><span>     }</span><br><span> }</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__=
GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span> bool</span><br><span> platform_absolute_pathname(const char=
 *pathname)</span><br><span> {</span><br><span>diff --git a/src/openvpn/pla=
tform=2Eh b/src/openvpn/platform=2Eh</span><br><span>index 784427bb=2E=2E22=
3fb4c 100644</span><br><span>--- a/src/openvpn/platform=2Eh</span><br><span=
>+++ b/src/openvpn/platform=2Eh</span><br><span>@@ -112,7 +112,12 @@</span>=
<br><span> </span><br><span> FILE *platform_fopen(const char *path, const c=
har *mode);</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, =
40%);">-int platform_open(const char *path, int flags, int mode);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef _WIN32</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+typedef int platform_mode_t;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#else</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+typedef mode_t platform_mode_t;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+int platform_open(const char *path, int f=
lags, platform_mode_t mode);</span><br><span> </span><br><span> #ifdef _WIN=
32</span><br><span> typedef struct _stat platform_stat_t;</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2419=
?usp=3Demail">change 2419</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2419?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatch=
set </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: I0b6b511695ffe5064f97bb736ed998e2d2e342af </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2419 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocar=
u &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>

</body></html>
--vgTnk+fom+4=--


--===============8974532682848725374==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8974532682848725374==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8974532682848725374==--

