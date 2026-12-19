Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EF7606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FVJOCDKs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BOHeE8ku;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hejDJYq2;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XZE2pU/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=LKLAI2mOLzqeqTCoXPUOCWWpKVQBtAvTXBPzzfM4pkc=; b=FVJOCDKsoLpbHXNE4d98MfCHX7
	cFifZWdgO7wuplSXYFsL2PboYXljlSAsLOlrmuIg0cKNixVnbN+W0SzJXVfgkJOY6/ic2MrYsd74v
	YA3dPQ+9ldB5FjAgApzN1hpFRBgOVxVLinY/McoPVqFjInalOcyFNkKcF9/fTIT2DB/k=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xejEK-000000004Z1-3RjS;
	Sat, 19 Dec 2026 01:27:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xejEI-000000004Xc-1Uv6
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:27:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V5yNHUd9X7+htjryKCHQTtWJ6CkpM/gxN97qSXmZNrY=; b=BOHeE8kuLY7MKs7OaPeUQk6SXR
 fSyzqoS5kvZr+qMc21dsdLNdWSrZE8yhMNpM+y6Baj2O5oG7s9ZxGKWC+AANEQKS5xQc4pIkLk0W7
 9DoO8bzjhYbVUIPKf5bunPLu2wEdcIdNKHrwJ0uPrpGg/TgSwY+jXxzGUhK7Ml6o4ED4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V5yNHUd9X7+htjryKCHQTtWJ6CkpM/gxN97qSXmZNrY=; b=hejDJYq2v/jR5NJPCvG4ufwVni
 rpEwxhkHSsdhnQmGZafITftMIDGqB3MKfnC043CMFYw9AaQ9qglkbxMkiYi+cyZ/oXofxPS5cKXsh
 uDH4MQtGW01JfJBT9kp5OLx9xIpn36RhCp7gRFHsVQP/xkmO1aAGDKXdFyCcrdq5YPFA=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xejE2-000000004Qo-3zBt for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:27:07 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1637398f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797643620; x=1798248420; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V5yNHUd9X7+htjryKCHQTtWJ6CkpM/gxN97qSXmZNrY=;
 b=XZE2pU/zPRTmSft8LvLhSTEO46Fo9vP9SmF1QsCFGoQpwjEGrWJNX/1WJZHQTLC4cw
 H5YR9IX54Pu+833MTThXbc2TyxzclakFlGmZb8yabsLy/yc3HD0JZjBxv0hmxLYxvPOx
 Yz+qGxNlcobKwDXwhv5s6I/WpEqHfLBqLnJ6v4mGsWdHMp89ounjgbQ9mNr/ZAgNUc9E
 d2eb9wmcq+622nHWIUCXuPxQ4iAd1fAfBPsmNNKDFTR1KJu6PafJMQU++R5kSsJ1UGa3
 iNd0rzwRlDvr49le7d2PIJN8eyDmsAIiRBVex5UlTHepFmzGb42ZsqHpd2R+T7EjztGq
 bawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797643620; x=1798248420;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V5yNHUd9X7+htjryKCHQTtWJ6CkpM/gxN97qSXmZNrY=;
 b=J6xo5daIhMZuiaAnGtqhTzZthK6RDGMdql5F/viI6cRW9A2PqOxcpPZbFO7S7abFhe
 ZGNu+O/P2H2MUSSdlMrt0nkfXScIX3C3GcH5i1Z5JYrEjeLWX8pQw6PTnMSjdVhXUHW5
 7j1TUwct+COqyGGXVcHpy8DoVaIxPBHFoHPtgOmpnwGb2ZvAUeEF9swMPuB151+3XDGi
 8i5MhYLVOEA3q4oyzaaXVZ40vvQYOrp9bTrjDdjffm+fdooZCeKQTYk/Vb2Ox20ZX1rK
 6oEHp8Llj7ya1ttgiZdze3gJlAYxjSKHfQPni6Ci15c+0CH8CDSjOvax/Iq02LzpHBsq
 kIqg==
X-Gm-Message-State: AB4q+uFYgQIXSrqCa9Ug8lF17OKBrVjZVkjH+CBLPw9wYvvsV7IK3Y8I
 cu8cGX0NXus78K87t20oyTwbTbJxCI/e5RDwSrbWmxHl7unkt5Iy/K0rCM2JwXYuUMOT9VwqqTN
 0pXT1xGjXcdn8wEc2eOjNt7vqbNaGQtOixt02ZkRnewune0HsfD90nKAderc7zXbTX/jC
X-Gm-Gg: AZFdTZd3ptO75l1pQd+6IzWNso/KLLrMWbvI5xSoU+JW0fLpMc+BGRcC1R1nOn9EmMx
 CiisdSoeNj+GGyo2awv/3LcZR9FqEyTQ7b9K6dct1GlkX5lHU6H6tusGCkRy84add6GYbhEDbZJ
 SM0/TjAXKuJrMTx4D/5vVP678P1knYvJnehETFTnQxpSredOeFZ2x1UWGWO7Lklc0SO/AMJ68Vb
 IBo3ATBpg5eSd0oBlMrt2teLN2xmqorgC7S0FUakxqmU67qG9gNCly/56+x4BwpZbUaJCoLkfxv
 RiCV6GdVUEAJSVad4wSxe8xn3M66kyyxAlRUYbTuPbOx6xJIaI/p61/SM7/SONzk5oxAUu6sBMG
 su6L6+ann/2Lbvf1nIslavp1m5vfC6uagMp0KQBbwIBG5YPJTa1wozX3QbnfDVhdE25qCqWuGLd
 ybI25gQmKWorgDXXMLoEzmxINBKjnnEiYHh7HSOyJROf5hrHY7vL6ByT5mIeaPfVYNcZ/Na2rR9
 Vsadb4jxS6QBRmJ2plJycjpjLFX9buR1UqvstAAZS4xBOxarkHDDZfiQPLXGO4lNLooJjg+LLJY
 SDMZQ8wj8SeInELdjeCsTHhPiS6qzBLe61bglMMOr+vtVUKadTPDbWoE683C0/WRYaJ0bGGxhcH
 sWkhPJDHbC01yIFGy7Gr+n6Ji4GRdmCFR09VPaZMRshEOIlLMtIl4hByGr1t3dysIZNxJeti/ad
 bwvBRWn9IY24LeAz4JUpJRWHnEqqk+Sn3+TGgMhA==
X-Received: by 2002:a05:6000:186b:b0:4aa:8da8:4bbc with SMTP id
 ffacd0b85a97d-4eee1ccd8d8mr327081f8f.36.1797643620258; 
 Fri, 18 Dec 2026 17:27:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm348836f8f.57.2026.12.18.17.26.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:26:59 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 01:26:59 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
X-Gerrit-Change-Number: 2450
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2450?usp=email>
X-Gerrit-Commit: 793d4cf35900f023e6e24facede26bbeff715d8c
References: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjE4MDAwLkk5YTg1YjNiOWY5ZWMwM2U1Njg0ZDAyYWVjNjM0YWNjMTNiOGVlNzQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <81e275b7ea0ba97dbea58ca9f2ebe82cd8c3bced-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xejE2-000000004Qo-3zBt
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: manage: Clear
 management command arguments after use
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1667683119417878435=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1667683119417878435==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="iiDJZPEKPb4="; charset=UTF-8

--iiDJZPEKPb4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2450?usp=3Demail

to review the following change=2E
=


Change subject: manage: Clear management command arguments after use
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

manage: Clear ma=
nagement command arguments after use

GUIs pass the user's password and the=
 private key passphrase to OpenVPN
with the "password" management command=
=2E man_process_command() splits the
command line with parse_line(), which =
copies every argument into a gc
arena, and gc_free() releases those copies =
without clearing them=2E The
command line buffer itself is cleared in comma=
nd_line_next(), as is the
decoded password-base64 value, but the parsed cop=
y of the password stays
in freed memory=2E man_read() also leaves the last =
bytes it received in a
256-byte buffer on the stack=2E

Clear the parsed ar=
guments before gc_free(), and the receive buffer
before man_read() returns=
=2E

Found by scanning freed heap blocks for a known password while a clien=
t
got its username and password over the management interface
(--management=
-query-passwords): one block freed in man_process_command()
held the passwo=
rd=2E With this change, none=2E

Assisted-by: Claude Code:claude-opus-5-5
C=
hange-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
Signed-off-by: Hansaem =
Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/manage=2Ec
1 file changed, 9 in=
sertions(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/50/2450/1

diff --git a/src/openvpn/manage=2Ec b/src=
/openvpn/manage=2Ec
index 8c30a13=2E=2E36c2172 100644
--- a/src/openvpn/man=
age=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -2352,6 +2352,13 @@
         {
    =
         man_dispatch_command(man, so, (const char **)parms);
         }
+
=
+        /* Commands such as "password" carry secrets; clear the copies
+  =
       * parse_line() made before gc_free() releases them=2E */
+        fo=
r (int i =3D 0; i < MAX_PARMS && parms[i]; ++i)
+        {
+            sec=
ure_memzero(parms[i], strlen(parms[i]));
+        }
     }
 
     CLEAR(par=
ms);
@@ -2606,6 +2613,8 @@
             man_reset_client_socket(man, false)=
;
         }
     }
+    /* buf may hold a password command */
+    secure_=
memzero(buf, sizeof(buf));
     return len;
 }
 

-- 
To view, visit https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail
To unsubscribe, or fo=
r help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
G=
errit-Change-Number: 2450
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hans=
aemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--iiDJZPEKPb4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">manage: Clear management command arguments after use<br><br>GUIs =
pass the user&#39;s password and the private key passphrase to OpenVPN<br>w=
ith the &quot;password&quot; management command=2E man_process_command() sp=
lits the<br>command line with parse_line(), which copies every argument int=
o a gc<br>arena, and gc_free() releases those copies without clearing them=
=2E The<br>command line buffer itself is cleared in command_line_next(), as=
 is the<br>decoded password-base64 value, but the parsed copy of the passwo=
rd stays<br>in freed memory=2E man_read() also leaves the last bytes it rec=
eived in a<br>256-byte buffer on the stack=2E<br><br>Clear the parsed argum=
ents before gc_free(), and the receive buffer<br>before man_read() returns=
=2E<br><br>Found by scanning freed heap blocks for a known password while a=
 client<br>got its username and password over the management interface<br>(=
--management-query-passwords): one block freed in man_process_command()<br>=
held the password=2E With this change, none=2E<br><br>Assisted-by: Claude C=
ode:claude-opus-5-5<br>Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745=
<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>---<br>M src/=
openvpn/manage=2Ec<br>1 file changed, 9 insertions(+), 0 deletions(-)<br><b=
r></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; wh=
ite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn r=
efs/changes/50/2450/1</pre><pre style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec b/src/ope=
nvpn/manage=2Ec</span><br><span>index 8c30a13=2E=2E36c2172 100644</span><br=
><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manag=
e=2Ec</span><br><span>@@ -2352,6 +2352,13 @@</span><br><span>         {</sp=
an><br><span>             man_dispatch_command(man, so, (const char **)parm=
s);</span><br><span>         }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
/* Commands such as &quot;password&quot; carry secrets; clear the copies</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+         * parse_line(=
) made before gc_free() releases them=2E */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        for (int i =3D 0; i &lt; MAX_PARMS &amp;&am=
p; parms[i]; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
secure_memzero(parms[i], strlen(parms[i]));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span>     }</span><br><span> <=
/span><br><span>     CLEAR(parms);</span><br><span>@@ -2606,6 +2613,8 @@</s=
pan><br><span>             man_reset_client_socket(man, false);</span><br><=
span>         }</span><br><span>     }</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    /* buf may hold a password command */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    secure_memzero(buf, sizeof(buf=
));</span><br><span>     return len;</span><br><span> }</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?u=
sp=3Demail">change 2450</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2450?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2450 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body><=
/html>
--iiDJZPEKPb4=--


--===============1667683119417878435==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1667683119417878435==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1667683119417878435==--

