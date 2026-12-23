Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E162606A333
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RnmwQbwe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Iqxigh9f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UBD4jIuR;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fMVOK4p+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j+9hGdvrX5E5LVOF+srgjlxhUtXrstLqPsFYiRiRUYc=; b=RnmwQbwePCjwrCWlBYzxFDxohP
	1ZpEerW5+TVywUaG9ghaazELKyGDfnzU/UEr+P0a8CfpGOMwd+3wWEIBJn4FyWfxAAddqvRN4k/eW
	ErSwXn/8Y2FY3D59ehrDCalRHPE0dL3ukCp7nY77iWcMQREh3gjJ7GMEACUC2DfJLjxw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLEb-000000005CR-395c;
	Wed, 23 Dec 2026 12:14:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgLEa-000000005C5-18Yr
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:14:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TgGCPDsilYGD8umv0viN0HtEcd2uylyp+IarGQhVWmM=; b=Iqxigh9fymcVtfDxXTqZOACuWn
 BbVdc1rHX23epm6+H6xxrt+RTEN+OH8FJXmEny2QcnKvAAtlpV4cIuCQ58AoEJl6D1GXl8mdwjXhs
 yZuPK+xIHQGV9FAfe2Q7Vg7rZc3gvQPpyFv+AqlqW/8yUUISoPJG7SEYgNWkrYLNlug8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TgGCPDsilYGD8umv0viN0HtEcd2uylyp+IarGQhVWmM=; b=UBD4jIuRlZOq3dhYVXl12wgvDI
 igDnTYkeQAYaLLVLyjX4uGXc0jc9sY4yAUw7hedEyx/8OQwsGtrTO5g3udOIZ761uxSkkMF0CZwHU
 3gQLowN+Y1XMRLRRfI55aq9hvyWKOYUvj9Qix3Lsw7WY8tVJti6jfbI6Y0WXA8R7nRa0=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgLEY-000000005KQ-23qQ for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:14:20 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso1121246f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 04:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798028052; x=1798632852; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TgGCPDsilYGD8umv0viN0HtEcd2uylyp+IarGQhVWmM=;
 b=fMVOK4p+yeMTBXRC1TAzdAWhNqN/x5O7lzoIlxWz2GXz+hUaHyTLuqA0p97aMa9hr5
 CtEw342JVR89c4EYnh4XDyvwNco6bdDq5U21QcXEXW3vGFsBL9b5OLHMR/fATPL8JgCT
 jf/6j/ZiPcPxMe4GbWWCQrXqHY4cXxh0SdiW9vXmqunqaZe6O34KgyTeVPUBocPc20Gt
 ivHIcMYA4QwAr021MSpx/WFEbiwQqd4/e1Th0Ja+z7BZ7YKsFg0u8Way1frM8zcolwc4
 q3a4M6e5EWCXJsDWqLJswjkx/xFzJWKFn7nWMFIK3SW7p2fnmIYWPwXOf6pLWKaoDejD
 DaBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798028052; x=1798632852;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TgGCPDsilYGD8umv0viN0HtEcd2uylyp+IarGQhVWmM=;
 b=2zQDnPf/XWPnzbgtJU/qBu+Dnu/c6YmSOclJj4yodcAZUPayy3x0NsgwSSw9vps4U4
 6PhqXlWkb0KCBOlNM/b3GIhF1xdBTEYC6sLHqzIdBmtDGoJQ2TVaa98gUfYN891sxmQv
 47JugUoCYaKIEXQjusor9R6OaIfC1cWLTB7ZGk53RHyJbp0Ay9SVF0Yitlx2sjFJdyiE
 iLWtnSVhrnuOUrjV9hkT4RufhdEbjU/0YV8ir7FTh6Boytl/NwDM8t4AEaP71bnxOQ8C
 a7liYqm0cj3EnPwyq632d9yq2BpqjkTGNWGvmP3NCsJKbPYl0CMORH1zWuk/qBlBeRLd
 Wl2w==
X-Forwarded-Encrypted: i=1;
 AL+hErFoydDWwtTxR17pbtZ8iaWgi2cx2Mxk0+4sw2PUgEhYAe0jCD1rMAEX3WyztyOXBdRrBCOQ5Mro71T3VgpJ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGRbaGNjLJOLX28WHVSLA46eZOZnmFBQ+o3b6S4tXv2VHP4oNc4
 pAyKmYcE0Y4H3uU00teRjjSg4xTc/W13hH0lpsRjayvCsO8/7AKMqPHJYCT7ia6uXk6MIGFv2rP
 vm3233dhqspUdgAne6ikyynnJEyhG+AZbUgP/Dz2Ji08herAg5gotMnCN8jLTPtU5tosbNRdFVn
 oC9SNlEA==
X-Gm-Gg: AZFdTZeghUB7alJrhpUGBhuRqPuQ45tbZ059KVQb8MZYta+HwW8eVRb6EsRu6rz+d8B
 8ZJqpMIH7LTWKSl6/D8+6lxX7uSvvY29AfxxIiBbYDm+gnKi3X3bc/m4eY2M0eYcJ9/dpZWRAOB
 plh6DqxHF5uExT9cncETYtcHtRkKODU0ux81h4XuFoSt++bjEi5fPHU7U99wHB5nR4z8FyP3xpg
 BW+ZTgSYWmnUA25KoYYw8vTUV8gF8bdHnSA5aOYACSMLbXlk/oRyHjHQTZET+kZnd5w2O7Ymaa2
 QifZWM+R39jZrPTB9ykol5q+Sa4KJhFx9iSvaAj+Z/aEeDhukIOimGHq40TI35LTg60kNZVNvxW
 aDOPFpxnJB5CWukVsdzbnjtUzDa/+X/7KLl4afdxS8afb3DFE35rIIzOTQ8Fuwp8vY3378XmdjC
 3aDnm9PtjB//TALBQxbv9o+JX7TLhx0n2xKN2sKdb0mJK2uRBGBQSe3uPi/4DshAUdJgIuEMduh
 R4HRTaBwopwXXTGKYivr7LTmLG/kOSG1vYDL6uv4FBvIFYhvrDpA+32qsYnUIZ/vv6j543eOGrw
 QZV3xPZnJ78IQOHSKBbj/7N7HhdRJi4iYIbv4eTVqEa1ZFmCMprUNyw8B8BznLBp84yIh7DdP74
 6tn5rpDVG8OLxm0bXM3PT3B2CcT0wj/9WTX1SY8Mms89nMcRClAfbdz0VflQXmUe8ZkfnrSsWOV
 7AGB7qeg/DezXGJ/CU5ANhSDpfzaiJm7ixjczzWQ==
X-Received: by 2002:a5d:5d88:0:b0:4ef:e29:3975 with SMTP id
 ffacd0b85a97d-4effb7a5b69mr10480624f8f.8.1798028051670; 
 Wed, 23 Dec 2026 04:14:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm10959572f8f.41.2026.12.23.04.14.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:14:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 12:14:10 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e9786ebbb8d
X-Gerrit-Change-Number: 2460
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2460?usp=email>
X-Gerrit-Commit: 2e4b7e003e41300be9df8738dcbd6965dc084d0d
In-Reply-To: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
References: <gerrit.1797874601000.Id23036489d6b5aabfe0654f818902e9786ebbb8d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODc0NjAxMDAwLklkMjMwMzY0ODlkNmI1YWFiZmUwNjU0ZjgxODkwMmU5Nzg2ZWJiYjhkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2bdce8c2de53b27631126ee6ac58409d279c7b1e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgLEY-000000005KQ-23qQ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Windows: make
 overlapped_io->status a DWORD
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1158804427181918204=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1158804427181918204==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zfnQX/d+vp4="; charset=UTF-8

--zfnQX/d+vp4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2460?usp=3Demail )

Change subject: Windows: make overlapped_io=
->status a DWORD
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Windows: make overlapped_io->status a DWORD

We fill it with GetLastEr=
ror() mostly, so
this fits=2E

While looking at the code, fix some other
si=
gn conversion warnings related to
overlapped_io=2E

Change-Id: Id23036489d6=
b5aabfe0654f818902e9786ebbb8d
Signed-off-by: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460
Message-Id: <2026122222062=
6=2E26222-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42884=2Ehtml
Signed-off-by: Gert=
 Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/tun=2Ec
M src/openvpn/=
win32=2Eh
2 files changed, 7 insertions(+), 7 deletions(-)




diff --git a=
/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 904f3b5=2E=2Ed193a2a 10064=
4
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -3387,13 +3387,13 =
@@
         tt->reads=2Ebuf =3D tt->reads=2Ebuf_init;
 
         int len =
=3D maxsize ? maxsize : BLEN(&tt->reads=2Ebuf);
-        ASSERT(len <=3D BL=
EN(&tt->reads=2Ebuf));
+        ASSERT(len > 0 && len <=3D BLEN(&tt->reads=
=2Ebuf));
 
         /* the overlapped read will signal this event on I/O c=
ompletion */
         ASSERT(ResetEvent(tt->reads=2Eoverlapped=2EhEvent));
=
 
         status =3D
-            ReadFile(tt->hand, BPTR(&tt->reads=2Ebuf=
), len, &tt->reads=2Esize, &tt->reads=2Eoverlapped);
+            ReadFile(=
tt->hand, BPTR(&tt->reads=2Ebuf), (DWORD)len, &tt->reads=2Esize, &tt->reads=
=2Eoverlapped);
 
         if (status) /* operation completed immediately? =
*/
         {
@@ -3408,7 +3408,7 @@
         }
         else
         {
-  =
          const int err =3D GetLastError();
+            const DWORD err =
=3D GetLastError();
             if (err =3D=3D ERROR_IO_PENDING) /* operat=
ion queued? */
             {
                 tt->reads=2Eiostate =3D IOST=
ATE_QUEUED;
@@ -3445,7 +3445,7 @@
         /* the overlapped write will sig=
nal this event on I/O completion */
         ASSERT(ResetEvent(tt->writes=
=2Eoverlapped=2EhEvent));
 
-        status =3D WriteFile(tt->hand, BPTR(&t=
t->writes=2Ebuf), BLEN(&tt->writes=2Ebuf), &tt->writes=2Esize,
+        sta=
tus =3D WriteFile(tt->hand, BPTR(&tt->writes=2Ebuf), (DWORD)BLEN(&tt->write=
s=2Ebuf), &tt->writes=2Esize,
                            &tt->writes=2Eove=
rlapped);
 
         if (status) /* operation completed immediately? */
@@ =
-3462,7 +3462,7 @@
         }
         else
         {
-            const i=
nt err =3D GetLastError();
+            const DWORD err =3D GetLastError();=

             if (err =3D=3D ERROR_IO_PENDING) /* operation queued? */
    =
         {
                 tt->writes=2Eiostate =3D IOSTATE_QUEUED;
@@ -34=
87,7 +3487,7 @@
 int
 tun_write_win32(struct tuntap *tt, const struct buffe=
r *buf)
 {
-    int err =3D 0;
+    DWORD err =3D 0;
     int status =3D 0;=

     if (overlapped_io_active(&tt->writes))
     {
diff --git a/src/openvp=
n/win32=2Eh b/src/openvpn/win32=2Eh
index 4a15fb1=2E=2E4609627 100644
--- a=
/src/openvpn/win32=2Eh
+++ b/src/openvpn/win32=2Eh
@@ -210,7 +210,7 @@
    =
 OVERLAPPED overlapped;
     DWORD size;
     DWORD flags;
-    int status;=

+    DWORD status;
     bool addr_defined;
     union
     {

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: Id23036489d6b5aabfe0654f818902e97=
86ebbb8d
Gerrit-Change-Number: 2460
Gerrit-PatchSet: 3
Gerrit-Owner: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=


--zfnQX/d+vp4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2460?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">Windows: make overlapped_io-&gt;st=
atus a DWORD<br><br>We fill it with GetLastError() mostly, so<br>this fits=
=2E<br><br>While looking at the code, fix some other<br>sign conversion war=
nings related to<br>overlapped_io=2E<br><br>Change-Id: Id23036489d6b5aabfe0=
654f818902e9786ebbb8d<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<b=
r>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460<br>Message-Id=
: &lt;20261222220626=2E26222-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42884=
=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>-=
--<br>M src/openvpn/tun=2Ec<br>M src/openvpn/win32=2Eh<br>2 files changed, =
7 insertions(+), 7 deletions(-)<br><br></pre>
<pre style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/t=
un=2Ec b/src/openvpn/tun=2Ec</span><br><span>index 904f3b5=2E=2Ed193a2a 100=
644</span><br><span>--- a/src/openvpn/tun=2Ec</span><br><span>+++ b/src/ope=
nvpn/tun=2Ec</span><br><span>@@ -3387,13 +3387,13 @@</span><br><span>      =
   tt-&gt;reads=2Ebuf =3D tt-&gt;reads=2Ebuf_init;</span><br><span> </span>=
<br><span>         int len =3D maxsize ? maxsize : BLEN(&amp;tt-&gt;reads=
=2Ebuf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ASSER=
T(len &lt;=3D BLEN(&amp;tt-&gt;reads=2Ebuf));</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        ASSERT(len &gt; 0 &amp;&amp; len &lt;=3D =
BLEN(&amp;tt-&gt;reads=2Ebuf));</span><br><span> </span><br><span>         =
/* the overlapped read will signal this event on I/O completion */</span><b=
r><span>         ASSERT(ResetEvent(tt-&gt;reads=2Eoverlapped=2EhEvent));</s=
pan><br><span> </span><br><span>         status =3D</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            ReadFile(tt-&gt;hand, BPTR(&amp=
;tt-&gt;reads=2Ebuf), len, &amp;tt-&gt;reads=2Esize, &amp;tt-&gt;reads=2Eov=
erlapped);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   ReadFile(tt-&gt;hand, BPTR(&amp;tt-&gt;reads=2Ebuf), (DWORD)len, &amp;tt=
-&gt;reads=2Esize, &amp;tt-&gt;reads=2Eoverlapped);</span><br><span> </span=
><br><span>         if (status) /* operation completed immediately? */</spa=
n><br><span>         {</span><br><span>@@ -3408,7 +3408,7 @@</span><br><spa=
n>         }</span><br><span>         else</span><br><span>         {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            const int err =
=3D GetLastError();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            const DWORD err =3D GetLastError();</span><br><span>           =
  if (err =3D=3D ERROR_IO_PENDING) /* operation queued? */</span><br><span>=
             {</span><br><span>                 tt-&gt;reads=2Eiostate =3D =
IOSTATE_QUEUED;</span><br><span>@@ -3445,7 +3445,7 @@</span><br><span>     =
    /* the overlapped write will signal this event on I/O completion */</sp=
an><br><span>         ASSERT(ResetEvent(tt-&gt;writes=2Eoverlapped=2EhEvent=
));</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        status =3D WriteFile(tt-&gt;hand, BPTR(&amp;tt-&gt;writes=2Ebuf), B=
LEN(&amp;tt-&gt;writes=2Ebuf), &amp;tt-&gt;writes=2Esize,</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        status =3D WriteFile(tt-&gt;h=
and, BPTR(&amp;tt-&gt;writes=2Ebuf), (DWORD)BLEN(&amp;tt-&gt;writes=2Ebuf),=
 &amp;tt-&gt;writes=2Esize,</span><br><span>                            &am=
p;tt-&gt;writes=2Eoverlapped);</span><br><span> </span><br><span>         i=
f (status) /* operation completed immediately? */</span><br><span>@@ -3462,=
7 +3462,7 @@</span><br><span>         }</span><br><span>         else</span=
><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            const int err =3D GetLastError();</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            const DWORD err =3D GetLastError();</=
span><br><span>             if (err =3D=3D ERROR_IO_PENDING) /* operation q=
ueued? */</span><br><span>             {</span><br><span>                 t=
t-&gt;writes=2Eiostate =3D IOSTATE_QUEUED;</span><br><span>@@ -3487,7 +3487=
,7 @@</span><br><span> int</span><br><span> tun_write_win32(struct tuntap *=
tt, const struct buffer *buf)</span><br><span> {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    int err =3D 0;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    DWORD err =3D 0;</span><br><span>     int sta=
tus =3D 0;</span><br><span>     if (overlapped_io_active(&amp;tt-&gt;writes=
))</span><br><span>     {</span><br><span>diff --git a/src/openvpn/win32=2E=
h b/src/openvpn/win32=2Eh</span><br><span>index 4a15fb1=2E=2E4609627 100644=
</span><br><span>--- a/src/openvpn/win32=2Eh</span><br><span>+++ b/src/open=
vpn/win32=2Eh</span><br><span>@@ -210,7 +210,7 @@</span><br><span>     OVER=
LAPPED overlapped;</span><br><span>     DWORD size;</span><br><span>     DW=
ORD flags;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int sta=
tus;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    DWORD statu=
s;</span><br><span>     bool addr_defined;</span><br><span>     union</span=
><br><span>     {</span><br></pre><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail">change 2460</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2460?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id23036489d6b5aabf=
e0654f818902e9786ebbb8d </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2460 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--zfnQX/d+vp4=--


--===============1158804427181918204==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1158804427181918204==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1158804427181918204==--

