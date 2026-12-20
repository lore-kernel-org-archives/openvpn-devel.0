Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86676606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=b66Eq1Yp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lxm6l5VH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Jj7IlGW1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UXUiflX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yERr+Sd8oVVWrhHR+WMeY85Y0Psb1E0L0u+oALPljoM=; b=b66Eq1YpPQpXyDo7ab/z5MHfTz
	R9+G+4+nGzyzy45RWRUHBsiQildy/Z1uZNigFu4haY1jvbiRHQ8joJFuzh/3gPPGUv7I9/4gsZ2U6
	yqfS9fAcjeQqMbWlvkWjCPNoEuOLRp7IG8gQmRjFIegSxzze8lLY1MYrz9YjpzlnNQz0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGI8-000000006w1-13Sa;
	Sun, 20 Dec 2026 12:45:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGI5-000000006vv-433o
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:45:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ohqdSF7TmmnzfHnY9yUnw6vq0u0bqwN7BdRyt6a29dQ=; b=lxm6l5VHJ/Ms67O7uNCHIww/DQ
 oI3OnRUOQSvWYI5lDDRU+f4MozPBg66S7p1QSriWWtDlWJ8Tz6gU0ap+z7Vno0IJKdgvc3yE5UY3H
 /RPdMVp8quazVdd/qitgva5ZZA9iQzPCaDqxrXGheTp9e0kg3QNU6Oq6cXsdQ3E2kwnI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ohqdSF7TmmnzfHnY9yUnw6vq0u0bqwN7BdRyt6a29dQ=; b=Jj7IlGW1icNMkwvfi+u812KeRK
 m261rFrRWiyTk2Rth3+Khvdu0PntBHR0lnXrR8Jd/Z9sx0Tv79DGaZ+Maq9R4nKJ4itJ0zcsdt2Mo
 dqTlHNxjeEXyJEefipoRsWgDszvoKfy8K1cCjK8cA4JpcU3gATesJbqVL6zIvYVeY86U=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGI4-000000000y8-2Lvx for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:45:29 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so26072685e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 04:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797770722; x=1798375522; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ohqdSF7TmmnzfHnY9yUnw6vq0u0bqwN7BdRyt6a29dQ=;
 b=UXUiflX7nUhyjumHNwjuHPOMHnl2lSXAwPJ1jFPSfO56X/kMmINwwgN0kWsvuZOR5V
 s3FIP3lUcJexftBNsONA/SXyh+PFsbCM5Yw0qbvbxjG4czsUmSnrH6nrnTcjk+v/ac9J
 j+zppWu+1dVNc594CXXx2yDfpOtyIvsx90X3W+cts9HHC5D0ffdcnHf0GF08e6UIlgaZ
 FKGeIAySjKvDOnzmjMCvPYkNop0mVpy6xoEYzP8w+gZsAqEv5s8ad+rY0iKoHq1g5hKI
 Ml29VpUjZrMXk0yiorJ72GNCqfkCOhyDqEMajxsMxiavN/vJL4euoh/BGmVBkyvfoUMU
 FVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797770722; x=1798375522;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ohqdSF7TmmnzfHnY9yUnw6vq0u0bqwN7BdRyt6a29dQ=;
 b=QbKFSBbplvnJtiMspIZpq7n8duWKu8/rpSvyXw7aABW09LYNzwgSYcZlKLXDgjr69w
 OwM7eGE8u3n75AjrEn9fWMBJ7lmyL6RaQwIMCuy/GcYQv01FZcnXkeV31v9SkbrompIV
 E5gtJShasuR1eL9MbaSdt5elauenk0DUUPSedM9ZExi9o3YagHFNNY4nraD0JgFL7FGM
 uWE5HIc1cZkyGWUy1zRvf5paQONEwS+RTgx4RWfXMhx96WHdCXPEWGM/IsMSXah12d7/
 MsC9WGly9vUYoKFwt4rviJVXvkmMXwAgtbX1SSyyTCnfoDkrh5WUxi5TPTYRpptgPE2L
 Z+jg==
X-Forwarded-Encrypted: i=1;
 AL+hErE3NpSmji8DUXOJv/D+h31sqNt9gJZugBMVMbORKATLT5wY1J/qPf3GzA+6q49OHsNfhB1dIEmahr4+jD47@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFNfXctLlUZ9TY50De0NjJ3vnJew0uRxGnYT16kNe2nFoUYbtnN
 IOpx71EKIuQWSDqCWTfNoLWkwcgqdfyoSZg95GnM5MzMFlcdvC96r/ebU4EPbComo83Dbn87FSB
 eNYitAufOLbJfvjVnFAiYEACSU34Z/r80iflAopnOJI3HDGw6dUnJ2uz+JGzt5yIwlXL/
X-Gm-Gg: AZFdTZeyiL/Da0a1XFo2yHhsyaFthMvXvPtgnDyhZILATWFqZ5DZaGWRQI0CIq26gs7
 qMA4vuwvdnXVz4eXC6Nlx8tNmcMfwudr6WrxVbwOK9R9ZRma8r9frq3PdNzKgdqJH/5g1o508O0
 sGBmWdYBO9AreBkpy4oHkhkHV7+rUv4Vmr98ue2ya06JkBcLX/u0qlD2pQNhFHAG8wiJIp1Iu/O
 kfiai5O1Mo5IJJFTsHSqRPifs/1meyCQ1SNNtGzVG/Ngo/jXW1c0Nlxi80KEkrImdddy8PqZu5y
 hncpDu1WdcHLRfJ0Yfx/5qdvR/r7aq8gYuvrz1NERCjG9NLMN1Pn6yUHzaRj1yAsPgeJhq+Z9MF
 FGrVJPg9yBV7PbAFmdfgzTFj78BGMl35ssuKM36ReeW6Y2brU8sfs/j/CWvdNFNryk9EfVLGUrB
 FHGHyl/xEV//JdKqf2sVvGETTQErGqEvIc8UhY2QWdRp9pM3wmezQPr4qEokB5oOpMTg0mvaOg2
 dBEFdyLfUXDBB0dlf9A2W9zlZfRD33tira/aSj0WY/scSUc6ureJAXDGKdLS/DrJauko53WvBiY
 nd5gERVzlhY6rXtY9rORNUwYxTFHk3BpLIf8bWpIwg1qTY7OcBcqrGtJsbJ1LWKuizNUVBnrXle
 7nvEnsrziW/Q+8CK0MoA4+WuhTUUOAf58swGGHPGE01Nz5XjQ1o+dsJin83kTQ/FhFA0iXRAfax
 tzhJMPHluuA/xw0fFtA7RVYBs2FvHfZKY77THJ5g==
X-Received: by 2002:a05:600c:674d:b0:4bd:b5ad:cc74 with SMTP id
 5b1f17b1804b1-4bdb5adcdb9mr56990415e9.2.1797770721793; 
 Sun, 20 Dec 2026 04:45:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e033bsm9886458f8f.36.2026.12.20.04.45.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 04:45:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 12:45:21 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
X-Gerrit-Change-Number: 2450
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2450?usp=email>
X-Gerrit-Commit: be3a32666f413e708152c42601184d3c418f6f35
In-Reply-To: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
References: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjE4MDAwLkk5YTg1YjNiOWY5ZWMwM2U1Njg0ZDAyYWVjNjM0YWNjMTNiOGVlNzQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4459b59d933c8d996cc9e6a6a9f8c6fa62be4965-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGI4-000000000y8-2Lvx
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4535586269926508352=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4535586269926508352==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kdJJOfK7s7A="; charset=UTF-8

--kdJJOfK7s7A=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2450?usp=3Demail )

Change subject: manage: Clear management co=
mmand arguments after use
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

manage: Clear management command arguments after use

GUIs pa=
ss the user's password and the private key passphrase to OpenVPN
with the "=
password" management command=2E man_process_command() splits the
command li=
ne with parse_line(), which copies every argument into a gc
arena, and gc_f=
ree() releases those copies without clearing them=2E The
command line buffe=
r itself is cleared in command_line_next(), as is the
decoded password-base=
64 value, but the parsed copy of the password stays
in freed memory=2E man_=
read() also leaves the last bytes it received in a
256-byte buffer on the s=
tack=2E

Clear the parsed arguments before gc_free(), and the receive buffe=
r
before man_read() returns=2E

Found by scanning freed heap blocks for a k=
nown password while a client
got its username and password over the managem=
ent interface
(--management-query-passwords): one block freed in man_proces=
s_command()
held the password=2E With this change, none=2E

Assisted-by: Cl=
aude Code:claude-opus-5-5
Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee=
745
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Acked-by: Razvan Cojoc=
aru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2450
Message-Id: <20261220100056=2E8970-1-gert@greenie=2Emuc=2Ede>
=
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261220100056=2E8970-1-gert=
@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
-=
--
M src/openvpn/manage=2Ec
1 file changed, 9 insertions(+), 0 deletions(-)=





diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 8c3=
0a13=2E=2E36c2172 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/man=
age=2Ec
@@ -2352,6 +2352,13 @@
         {
             man_dispatch_command=
(man, so, (const char **)parms);
         }
+
+        /* Commands such as =
"password" carry secrets; clear the copies
+         * parse_line() made be=
fore gc_free() releases them=2E */
+        for (int i =3D 0; i < MAX_PARMS=
 && parms[i]; ++i)
+        {
+            secure_memzero(parms[i], strlen(=
parms[i]));
+        }
     }
 
     CLEAR(parms);
@@ -2606,6 +2613,8 @@
  =
           man_reset_client_socket(man, false);
         }
     }
+    /* b=
uf may hold a password command */
+    secure_memzero(buf, sizeof(buf));
  =
   return len;
 }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2450?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
Gerrit-Change-Number: 2450
Gerrit=
-PatchSet: 2
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering =
<gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>

--kdJJOfK7s7A=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2450?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">manage: Clear management command a=
rguments after use<br><br>GUIs pass the user&#39;s password and the private=
 key passphrase to OpenVPN<br>with the &quot;password&quot; management comm=
and=2E man_process_command() splits the<br>command line with parse_line(), =
which copies every argument into a gc<br>arena, and gc_free() releases thos=
e copies without clearing them=2E The<br>command line buffer itself is clea=
red in command_line_next(), as is the<br>decoded password-base64 value, but=
 the parsed copy of the password stays<br>in freed memory=2E man_read() als=
o leaves the last bytes it received in a<br>256-byte buffer on the stack=2E=
<br><br>Clear the parsed arguments before gc_free(), and the receive buffer=
<br>before man_read() returns=2E<br><br>Found by scanning freed heap blocks=
 for a known password while a client<br>got its username and password over =
the management interface<br>(--management-query-passwords): one block freed=
 in man_process_command()<br>held the password=2E With this change, none=2E=
<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: I9a85b3b9f9e=
c03e5684d02aec634acc13b8ee745<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gma=
il=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450<br>Message-Id: =
&lt;20261220100056=2E8970-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lor=
e=2Ekernel=2Eorg/openvpn-devel/20261220100056=2E8970-1-gert@greenie=2Emuc=
=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---=
<br>M src/openvpn/manage=2Ec<br>1 file changed, 9 insertions(+), 0 deletion=
s(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec b/src/openvpn/man=
age=2Ec</span><br><span>index 8c30a13=2E=2E36c2172 100644</span><br><span>-=
-- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manage=2Ec</s=
pan><br><span>@@ -2352,6 +2352,13 @@</span><br><span>         {</span><br><=
span>             man_dispatch_command(man, so, (const char **)parms);</spa=
n><br><span>         }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Comma=
nds such as &quot;password&quot; carry secrets; clear the copies</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+         * parse_line() made b=
efore gc_free() releases them=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        for (int i =3D 0; i &lt; MAX_PARMS &amp;&amp; parms=
[i]; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            secure_m=
emzero(parms[i], strlen(parms[i]));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        }</span><br><span>     }</span><br><span> </span><b=
r><span>     CLEAR(parms);</span><br><span>@@ -2606,6 +2613,8 @@</span><br>=
<span>             man_reset_client_socket(man, false);</span><br><span>   =
      }</span><br><span>     }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    /* buf may hold a password command */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    secure_memzero(buf, sizeof(buf));</sp=
an><br><span>     return len;</span><br><span> }</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Dem=
ail">change 2450</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2450?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2450 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Han=
saem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--kdJJOfK7s7A=--


--===============4535586269926508352==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4535586269926508352==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4535586269926508352==--

