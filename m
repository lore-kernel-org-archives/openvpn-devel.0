Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C96E606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jhVIBYwi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fyQU/THT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=djTw6IWf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GbMzK5n/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0SGZG6zSkYS6ExRjij2WT3iR9SAR6yFmFcminZ76WmI=; b=jhVIBYwiCrJ3VBsmLA1nri5s+0
	lWbMPIpD5EKXOwugn6qpN+o31g5L41NXWX4r03Ypi4T1YwlpocHkcZtu8etN6dow/9n17um0Fh/LZ
	dY2ItOc5tH0TArgtttogQ3ArhMZRtNtA4hCPPVY/zkwmgRmlTmXdr7kzxneOigQPJXd8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGI6-000000007T9-3dW7;
	Sun, 20 Dec 2026 12:45:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGI4-000000007T2-2lbs
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:45:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pIOtxLLVRJAMVXDATZLbnzHT2XXuh4SHyggUKXRgu98=; b=fyQU/THTMtDnvyBNo6DNXPQKEl
 WPfpHt7db1HlK95flxVtqRNy+Jub5cwFKuCs7akuYxIq98OadKj/6VbnNtpK0135o7PcNHCXC9YiG
 MMdIuM0IDMP4ufrR19Zzc3EbJ6RMQWSWJoL0fXiQzKPXKVZHvwmF+TaDZBI6+YmhiGmU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pIOtxLLVRJAMVXDATZLbnzHT2XXuh4SHyggUKXRgu98=; b=djTw6IWfUKPCRUah35ooCa/5yE
 8X3XXf1EPhrTdMs9enDovU0rK/DZg70IfcjRnhsBZKlOE2OPv+1J9L8AAF56ON0WGF+vEQNDZzmpb
 GqgJEsGSQfIYQxvQydJ1AW9c7kvAULSbU2zSwFjXR8E4DLHDseGjDnnI20KNRWKFJWzI=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGI3-000000003jO-36sA for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:45:28 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso26460415e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 04:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797770721; x=1798375521; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pIOtxLLVRJAMVXDATZLbnzHT2XXuh4SHyggUKXRgu98=;
 b=GbMzK5n/fHUS4e4BfAVeeoA8mr+5scHv9CdULJb3sMfoMb9pAWi5fJYSK5L9dtAyXS
 Lhzo8y4ehG9AEsgLHkyHUXz4rd4soRYlPYnKAC6QZdCMmGF+lsm/X2OQ/92rSG8JBCrb
 bAA6+vQbvcu7xmJTItnQh3IZksGbabbrLlApS/g7Vawty9ZHH+TLch46E4tH+mFmFpqM
 BL3RtPUtXMIY4Ek8NISIhVjokel9WtkGIzdWhYAodIEdK0Ub6sQreAvSPKVmlJsrzJJL
 R1b9Jwsn7BBsQtD0cfKWyZgb7Q/WVgI1AaqXVYw6WMim0MwapK93PpON3NcR88Mtrj4T
 KNjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797770721; x=1798375521;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pIOtxLLVRJAMVXDATZLbnzHT2XXuh4SHyggUKXRgu98=;
 b=jGJ759DWKSXq5YAeNz6VluKIs2JylK3fwXPJJgf27ntd0ezdMYjlcPz/iWv5UybnGs
 sZA4XNANq+9STVhbcu2yAvF3RcuzJY0xoznMhNaw+RusyOuPu0FQe6OvBE81lb39tIpM
 chpbmUVcZnNsRew+WSmq62upsvGTZ/VQlTXb7rBtX85pxqQcH6vql3niwVWLBmHPjjS5
 hQnVG8sOiPTxwnS20x3YGHHqThfJXDRDu1yGoTPQoxAkEhODsBQOckIlQ7Izx6acHwDB
 XF2VIjtUG6/XrXtMp884gdzPv5neL890N2kSHvVD6RAoHQZo37bw1k5iiZvJpjIs3++4
 rWYw==
X-Gm-Message-State: AB4q+uG2+D/EhsjCB+h0I2lnJ4jps1fqnuTqEVqpVSxEOxWvMNBfkmgU
 MheVWOowlqLtl1q5P88bA7OgFIKRdiW5LN+Nib6gITICmRR3sjSMLto6nqbMT66Ofd0kCRG3SZV
 WEl2jbBJmvSWCmHVQAYMvyZ+TnPL347LpKb2+XwUORmJggEKWcrAOqD1CVm6ZxF57XqOC
X-Gm-Gg: AZFdTZfBnU3D7P/At9inrUAV+PX8gLMHBQL0SVS598McvFLRLyvDrFVX/5eFqY8/p33
 5am8ionN9Kav11FSuWoHV37IRUxSTk2KCpVJ0FoHcXktEwxWhKfCJc9Cn+2eMiO7bT7zXJxwgC9
 pMmAMT2dWI2Sh1LA9YaPjwfXUikxH3hM2C/RCF+zM1T4srj/chsTpYXIm9b8Iz6JOy78m+Qnj+4
 S7oJhmyrZD5ehY+Inx5T/KDJjUE+QWg3GimdhR3vm/w8PwxPILYGSOAVMYi3ScE6sgbDvTJg6E8
 zpkpsOuGnZSE7iH7M078uXcY9PKhzkF3len5X0wKgZl98unA0oOA5SpJDJ4oXB7dEvAU0VVrw2X
 QB1FMg17mU5ht6ua3xxiIJbvZ2SktRsTAVrW0sz/aLRUwEnTXEISXWmgPVLghXFXS4HZ2IbHOLf
 uFiQBXJTza7T+D8QgYzfa65sIq8R95Vtrq23YKJqEw++MXwKxj6vjEhPHEgtuVwAVhAU0ky4hGv
 w87afY1McMQTnXa2w3z/HPjxjZUhG0/s7gEWP7OVcE1HYP/MoaPmxFYgz1ZtJv+zFzIVeb5TYcE
 yY3jfn0bvatUczKBx882Hooif7u2tVypL6nOHeRZWdhOZhAOoqe3UJe7myf/iVXVLiIwzFY99AK
 y6JTngUN8NHPhZdix6ewSgYbZyKO3jkaC7omknFYHIcIOEx8Ut3mg8nPbiDizjPNPaX9XlslvBZ
 T2gi0VMUsi9UdMYhL/d7qGxWUlpN9UrhTkno1fhQ==
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bdb2569bacmr81263115e9.19.1797770720970; 
 Sun, 20 Dec 2026 04:45:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm80506085e9.15.2026.12.20.04.45.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 04:45:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 12:45:19 +0000
To: Hansaem Wi <hansaemw@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745
X-Gerrit-Change-Number: 2450
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2450?usp=email>
X-Gerrit-Commit: be3a32666f413e708152c42601184d3c418f6f35
In-Reply-To: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
References: <gerrit.1797643618000.I9a85b3b9f9ec03e5684d02aec634acc13b8ee745@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjE4MDAwLkk5YTg1YjNiOWY5ZWMwM2U1Njg0ZDAyYWVjNjM0YWNjMTNiOGVlNzQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4459b59d933c8d996cc9e6a6a9f8c6fa62be4965-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGI3-000000003jO-36sA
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1589511144819362445=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1589511144819362445==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="r9nCRfiZVp4="; charset=UTF-8

--r9nCRfiZVp4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=
=3Demail )

The following approvals got outdated and were removed:
Build-Re=
quest+1 by Gert Doering, Code-Review+2 by R=C4=83zvan Cojocaru


Change sub=
ject: manage: Clear management command arguments after use
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

manage: Clear management com=
mand arguments after use

GUIs pass the user's password and the private key=
 passphrase to OpenVPN
with the "password" management command=2E man_proces=
s_command() splits the
command line with parse_line(), which copies every a=
rgument into a gc
arena, and gc_free() releases those copies without cleari=
ng them=2E The
command line buffer itself is cleared in command_line_next()=
, as is the
decoded password-base64 value, but the parsed copy of the passw=
ord stays
in freed memory=2E man_read() also leaves the last bytes it recei=
ved in a
256-byte buffer on the stack=2E

Clear the parsed arguments before=
 gc_free(), and the receive buffer
before man_read() returns=2E

Found by s=
canning freed heap blocks for a known password while a client
got its usern=
ame and password over the management interface
(--management-query-password=
s): one block freed in man_process_command()
held the password=2E With this=
 change, none=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I9a85=
b3b9f9ec03e5684d02aec634acc13b8ee745
Signed-off-by: Hansaem Wi <hansaemw@gm=
ail=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450
Message-Id: <20261220100056=
=2E8970-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn=
-devel/20261220100056=2E8970-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert =
Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/manage=2Ec
1 file chang=
ed, 9 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/50/2450/2

diff --git a/src/openvpn/manage=2E=
c b/src/openvpn/manage=2Ec
index 8c30a13=2E=2E36c2172 100644
--- a/src/open=
vpn/manage=2Ec
+++ b/src/openvpn/manage=2Ec
@@ -2352,6 +2352,13 @@
        =
 {
             man_dispatch_command(man, so, (const char **)parms);
      =
   }
+
+        /* Commands such as "password" carry secrets; clear the cop=
ies
+         * parse_line() made before gc_free() releases them=2E */
+   =
     for (int i =3D 0; i < MAX_PARMS && parms[i]; ++i)
+        {
+        =
    secure_memzero(parms[i], strlen(parms[i]));
+        }
     }
 
     CL=
EAR(parms);
@@ -2606,6 +2613,8 @@
             man_reset_client_socket(man,=
 false);
         }
     }
+    /* buf may hold a password command */
+    =
secure_memzero(buf, sizeof(buf));
     return len;
 }
 

-- 
To view, visit=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3Demail
To unsubscribe=
, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/se=
ttings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn=

Gerrit-Branch: master
Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13=
b8ee745
Gerrit-Change-Number: 2450
Gerrit-PatchSet: 2
Gerrit-Owner: Hansaem=
 Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-R=
eviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--r9nCRfiZVp4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Hans=
aem Wi=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Build-Request+1 by Gert Doering, Code-Review+2 by R=C4=83zva=
n Cojocaru</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">manage: Clear management command arguments afte=
r use<br><br>GUIs pass the user&#39;s password and the private key passphra=
se to OpenVPN<br>with the &quot;password&quot; management command=2E man_pr=
ocess_command() splits the<br>command line with parse_line(), which copies =
every argument into a gc<br>arena, and gc_free() releases those copies with=
out clearing them=2E The<br>command line buffer itself is cleared in comman=
d_line_next(), as is the<br>decoded password-base64 value, but the parsed c=
opy of the password stays<br>in freed memory=2E man_read() also leaves the =
last bytes it received in a<br>256-byte buffer on the stack=2E<br><br>Clear=
 the parsed arguments before gc_free(), and the receive buffer<br>before ma=
n_read() returns=2E<br><br>Found by scanning freed heap blocks for a known =
password while a client<br>got its username and password over the managemen=
t interface<br>(--management-query-passwords): one block freed in man_proce=
ss_command()<br>held the password=2E With this change, none=2E<br><br>Assis=
ted-by: Claude Code:claude-opus-5-5<br>Change-Id: I9a85b3b9f9ec03e5684d02ae=
c634acc13b8ee745<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<=
br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450<br>Message-Id: &lt;202612201=
00056=2E8970-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2E=
org/openvpn-devel/20261220100056=2E8970-1-gert@greenie=2Emuc=2Ede<br>Signed=
-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openv=
pn/manage=2Ec<br>1 file changed, 9 insertions(+), 0 deletions(-)<br><br></p=
re><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/50/2450/2</pre><pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/src/openvpn/manage=2Ec b/src/openvpn/=
manage=2Ec</span><br><span>index 8c30a13=2E=2E36c2172 100644</span><br><spa=
n>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/manage=2Ec=
</span><br><span>@@ -2352,6 +2352,13 @@</span><br><span>         {</span><b=
r><span>             man_dispatch_command(man, so, (const char **)parms);</=
span><br><span>         }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* Co=
mmands such as &quot;password&quot; carry secrets; clear the copies</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+         * parse_line() mad=
e before gc_free() releases them=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        for (int i =3D 0; i &lt; MAX_PARMS &amp;&amp; pa=
rms[i]; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            secur=
e_memzero(parms[i], strlen(parms[i]));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        }</span><br><span>     }</span><br><span> </span=
><br><span>     CLEAR(parms);</span><br><span>@@ -2606,6 +2613,8 @@</span><=
br><span>             man_reset_client_socket(man, false);</span><br><span>=
         }</span><br><span>     }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    /* buf may hold a password command */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    secure_memzero(buf, sizeof(buf));</=
span><br><span>     return len;</span><br><span> }</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2450?usp=3D=
email">change 2450</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2450?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I9a85b3b9f9ec03e5684d02aec634acc13b8ee745 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2450 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--r9nCRfiZVp4=--


--===============1589511144819362445==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1589511144819362445==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1589511144819362445==--

