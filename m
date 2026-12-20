Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AE1606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dURDvd6B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mG2Ea4IC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MyaVWfWf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LDSwk20h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c0bfAPlTg+mf+5aAZmEiHXZrzVDTLFDa9NPCSKmP6sI=; b=dURDvd6BZ8VnhJjvQ/+k2smpBN
	fn3zyCFEidPZQK3uLlLTHCyOLsqs/rnys+bIq+n8VkjWg1BZY+WpnTmYjj7v/dkBDlmX82lKDB1IH
	Vtgp0U+efLwdRXSJ1q0IV76UadzTbjqxlxYlgFQAOWJgo78eswgMFZLObglpI8yrf0Bw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfGzx-000000008VW-19q5;
	Sun, 20 Dec 2026 13:30:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfGzw-000000008VN-0bDx
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:30:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x+DOznmAZbgMM91UqHZHcywShLVFbLgHPbjFeiqYYAs=; b=mG2Ea4ICpPQOcuAzy58D1aSW2N
 f3GV/mDLj2LCvVC5PxnKZUqg1OiEDAxsJItQLxJjpUy2dHbv3oJoATemhjwgJIk6YwBT+F0H6p7wI
 WP3WuJC9yOwKlKZzGBj/l1qpwdxYvyVvsz+CHjy6EgSstUtM3c+WGqwCcKSBVRYYfl8I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=x+DOznmAZbgMM91UqHZHcywShLVFbLgHPbjFeiqYYAs=; b=MyaVWfWfvyGwBdMsTemrPclS7V
 yvAv/3vWom4Wz6KFKd6iklTNA1sJPUUF+Nf8cfIFDlDc05rMg4wG3cwoAGVjF+BXYV9sTcoa0hcVI
 g92HBgZjCq1rlGpqaNaVl0vPozaRGqr3h8xlheG8MEodcJry+xCWnhBJELxGUzMZ2TmQ=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfGzu-000000004et-2Yl0 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 13:30:48 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso91231f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 05:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797773440; x=1798378240; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=x+DOznmAZbgMM91UqHZHcywShLVFbLgHPbjFeiqYYAs=;
 b=LDSwk20hGy2yMb+7uXS9uDKhpUWwi8FvSXFNAOrZzjN8YqrkCjs1UlJUWMmbFroa4i
 Y1WWhZcfRCBWMb4bA3OwLiY0WMeJljGsz0iIvfwhtAkiOSB15ZQ2UtShJ54xtVbeWYjF
 NVnbaeV6IgJUFu2kzo1po6f8d65GkZlBTRhyoPM9b5DUGOUiVEcdD4GDhIjGcy76DjPq
 f/L0Ersoi7HkGp4SdUoSlUAq/2PgYx0ixBxJZjMgTvLh72urNFnR2GdNNTKUqKg7CYT1
 1QYBL8xGJ+EyRKOr3nye2GTf+LV5cT8EF4HKmx6bUgUue3ZXyJR0C6A01SX/eA1YGr+u
 LWQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773440; x=1798378240;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=x+DOznmAZbgMM91UqHZHcywShLVFbLgHPbjFeiqYYAs=;
 b=JF+7V7bjKR97y7u6YdjEFdwyj9wtJAnD1uFLhwn1nptkTXIqeUh4ChsGhOYN0U3ieh
 MHD6e9OmH2aADq341ARUANbxBItCZ9KFIKRc3FOBm+qhaTdEDE6TJcPUF/ymreJ6VKU4
 MSTg+q8NcZQWXyInYM3VjwKxDO16upLv3GWvJx6bZvzmj3ByY+S+k9Dfd+g9XxzkHsil
 HLYXUUBR4tfyrj08eFOPD9pn+/QZYVxgwoVI9ncyeCqUktH3OxgZSZ4YvfEw2OxcUFak
 RvOMY1aSagByPSP6MzAj1ifK/2CEByqLKVJE9GWE6D1BSCV0/+K+IiCZXVkbsI1fJUQf
 fpYA==
X-Gm-Message-State: AB4q+uGc87qQvypot06UNuQ0aZjcSDXqX2t3kTXArOTnOXM1twNBSov6
 Ao9LPCSe/Y9ZmYmdlpCzDkDZtiH9U77LdVUQ6s8gIkTfARTCU9MXD434KsBFoJOU0iePoVfPgoQ
 NHL2a0Y9eJvuvbjANlmd9eI4e+e2eIRsSsTaQrguMVpbgNHrjYHB1VmRFnA/OOQqZKZci
X-Gm-Gg: AZFdTZex9UV7u8bHw8NHa2DG17A07Mr3ONarDP6hXOYQn2tIMMy7OksMEVyRQBOSztF
 kKxMCzXWyTIqRYjOYApbJaTSDJTdxO6IsHjNFtBVEBkGxvW3Saac5gIGgJF5yQz713OqA/ygg2b
 qgV9Z89/EIbcUFGe3OkdjKU6C8AOBZS7mN26lC4myglLn+//sbkK597HSDi8zpE/ZTSoCU+VB6E
 XiRDlGVvwybIXoIODi7nOxKmWadFA8fGJKyBoa/yzyUI/WmUd4sQO6rxVZDLwRzB0ZASwqSUPRq
 wZIqIPqG9wFj3ueNIkosyVsE1Ft1cphrjpTtsfRoH7ZaUaoPE97iGkzbcJUPUrIGjb+SJhvBXXY
 se/pH3KqzHe/69bgxJsyblzCKzFEKGmXSTN282+X+jfTP93Nco1gypiWefoDoZVka/biYwxhyI+
 e/M6A1zah1MEUPWewG+TF0cQVeN7ciUc07b7cKdWb5OsC6VaD+t33FxFsLt6rcXysdjDr7542p/
 1Jk9Od47LNiSHUUIyMIJJDDmNPudFg3e6c9NR8kWIsUHVW6OgRaJ4S1NICr4/W52yq1XTTzXeqs
 K0LtOoq7KG4uVKngc6kISSYpQaHkEh7JUHAQheWxHtgefDbDjrG+h1hPY6ieTTYRPsaRWV556PF
 Pe8734chJkgy+fnueS+13Zkxg9thsFlimimL7Inpd2zUSmdTTg1EpEW0TH0Q6SOPzfo9jbNfUYX
 YA+yOWtxoIprcZU8IH8nrBprQ/rudGcvGtU9xAWSs=
X-Received: by 2002:a5d:424b:0:b0:4e4:64f9:46d6 with SMTP id
 ffacd0b85a97d-4eee26700dcmr6143727f8f.49.1797773439852; 
 Sun, 20 Dec 2026 05:30:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm10591612f8f.40.2026.12.20.05.30.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:30:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 13:30:38 +0000
To: Hansaem Wi <hansaemw@gmail.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
X-Gerrit-Change-Number: 2447
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2447?usp=email>
X-Gerrit-Commit: 43ed807da09f2492157a932693620f6bf3bd9677
In-Reply-To: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
References: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjAzMDAwLkk5YmE4ZDMxMTcyYzUxZDM0YjE2NTg5NjE5YTZiOTE2NjhmYTIzNDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <06ce88ee65e296caf0e6e97e8e20dcf20e5cc186-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfGzu-000000004et-2Yl0
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_openssl: Have
 OpenSSL clear the received control channel plaintext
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
Content-Type: multipart/mixed; boundary="===============8449576229211145214=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8449576229211145214==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ok/NNL2nDhU="; charset=UTF-8

--ok/NNL2nDhU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Hansaem Wi=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=
=3Demail )

The following approvals got outdated and were removed:
Build-Re=
quest+1 by Gert Doering, Code-Review+2 by R=C4=83zvan Cojocaru


Change sub=
ject: ssl_openssl: Have OpenSSL clear the received control channel plaintex=
t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl_openss=
l: Have OpenSSL clear the received control channel plaintext

The control c=
hannel carries usernames and passwords, auth tokens and the
key method 2 ke=
y material=2E OpenSSL keeps received plaintext in its record
buffers until =
it is overwritten and frees those buffers without clearing
them; with SSL_M=
ODE_RELEASE_BUFFERS that happens whenever a connection
goes idle=2E On a se=
rver, the password of every client that authenticates
is left in freed memo=
ry this way, and the key method 2 material that
key_state_free() now wipes =
is still present in OpenSSL's copy=2E

Set SSL_OP_CLEANSE_PLAINTEXT (OpenSS=
L 3=2E0 and later), which makes OpenSSL
clear the plaintext after passing i=
t to the application and when the
connection is freed=2E LibreSSL and older=
 OpenSSL versions do not have the
option and are not affected=2E

Found by =
scanning freed heap blocks for a known password while a client
authenticate=
d against a server (--auth-user-pass, --auth-user-pass-verify
via-env, Open=
SSL 3=2E5=2E9): in each run the server freed three OpenSSL record
buffers h=
olding the password, plus 10 to 12 blocks that later reused that
memory=2E =
With this change, none=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-=
Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
Signed-off-by: Hansaem Wi <ha=
nsaemw@gmail=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447
Message-Id: <2026122=
0100033=2E8914-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/=
openvpn-devel/20261220100033=2E8914-1-gert@greenie=2Emuc=2Ede
Signed-off-by=
: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/ssl_openssl=2Ec
=
1 file changed, 7 insertions(+), 0 deletions(-)


  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/2447/2

diff --git a/src/ope=
nvpn/ssl_openssl=2Ec b/src/openvpn/ssl_openssl=2Ec
index 88644c4=2E=2E41ec9=
c3 100644
--- a/src/openvpn/ssl_openssl=2Ec
+++ b/src/openvpn/ssl_openssl=
=2Ec
@@ -273,6 +273,13 @@
 #ifdef SSL_OP_NO_RENEGOTIATION
     sslopt |=3D =
SSL_OP_NO_RENEGOTIATION;
 #endif
+    /* The control channel carries userna=
mes, passwords, auth tokens and the
+     * key method 2 key material=2E Ha=
ve OpenSSL clear its copy of the received
+     * plaintext after passing i=
t on, and when the SSL object is freed, instead
+     * of leaving it in it=
s record buffers=2E */
+#ifdef SSL_OP_CLEANSE_PLAINTEXT
+    sslopt |=3D SS=
L_OP_CLEANSE_PLAINTEXT;
+#endif
 
 #if defined(LIBRESSL_VERSION_NUMBER) && =
(defined(__GNUC__) || defined(__clang__))
 #pragma GCC diagnostic push

-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9ba8d31172c51d34b1=
6589619a6b91668fa2346c
Gerrit-Change-Number: 2447
Gerrit-PatchSet: 2
Gerrit=
-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--ok/NNL2nDhU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Hans=
aem Wi=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Build-Request+1 by Gert Doering, Code-Review+2 by R=C4=83zva=
n Cojocaru</p><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">ssl_openssl: Have OpenSSL clear the received co=
ntrol channel plaintext<br><br>The control channel carries usernames and pa=
sswords, auth tokens and the<br>key method 2 key material=2E OpenSSL keeps =
received plaintext in its record<br>buffers until it is overwritten and fre=
es those buffers without clearing<br>them; with SSL_MODE_RELEASE_BUFFERS th=
at happens whenever a connection<br>goes idle=2E On a server, the password =
of every client that authenticates<br>is left in freed memory this way, and=
 the key method 2 material that<br>key_state_free() now wipes is still pres=
ent in OpenSSL&#39;s copy=2E<br><br>Set SSL_OP_CLEANSE_PLAINTEXT (OpenSSL 3=
=2E0 and later), which makes OpenSSL<br>clear the plaintext after passing i=
t to the application and when the<br>connection is freed=2E LibreSSL and ol=
der OpenSSL versions do not have the<br>option and are not affected=2E<br><=
br>Found by scanning freed heap blocks for a known password while a client<=
br>authenticated against a server (--auth-user-pass, --auth-user-pass-verif=
y<br>via-env, OpenSSL 3=2E5=2E9): in each run the server freed three OpenSS=
L record<br>buffers holding the password, plus 10 to 12 blocks that later r=
eused that<br>memory=2E With this change, none=2E<br><br>Assisted-by: Claud=
e Code:claude-opus-5-5<br>Change-Id: I9ba8d31172c51d34b16589619a6b91668fa23=
46c<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Acked-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2447<br>Message-Id: &lt;20261220100033=2E8914-=
1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-d=
evel/20261220100033=2E8914-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl_openss=
l=2Ec<br>1 file changed, 7 insertions(+), 0 deletions(-)<br><br></pre><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/4=
7/2447/2</pre><pre style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;"><span>diff --git a/src/openvpn/ssl_openssl=2Ec b/src/openvpn/ssl=
_openssl=2Ec</span><br><span>index 88644c4=2E=2E41ec9c3 100644</span><br><s=
pan>--- a/src/openvpn/ssl_openssl=2Ec</span><br><span>+++ b/src/openvpn/ssl=
_openssl=2Ec</span><br><span>@@ -273,6 +273,13 @@</span><br><span> #ifdef S=
SL_OP_NO_RENEGOTIATION</span><br><span>     sslopt |=3D SSL_OP_NO_RENEGOTIA=
TION;</span><br><span> #endif</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* The control channel carries usernames, passwords, auth tok=
ens and the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * k=
ey method 2 key material=2E Have OpenSSL clear its copy of the received</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * plaintext after =
passing it on, and when the SSL object is freed, instead</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * of leaving it in its record buf=
fers=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef SS=
L_OP_CLEANSE_PLAINTEXT</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    sslopt |=3D SSL_OP_CLEANSE_PLAINTEXT;</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+#endif</span><br><span> </span><br><span> #if defi=
ned(LIBRESSL_VERSION_NUMBER) &amp;&amp; (defined(__GNUC__) || defined(__cla=
ng__))</span><br><span> #pragma GCC diagnostic push</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=
=3Demail">change 2447</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2447?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2447 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--ok/NNL2nDhU=--


--===============8449576229211145214==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8449576229211145214==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8449576229211145214==--

