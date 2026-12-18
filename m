Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E992606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eVrSZvMM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mZPml/5N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bdeU8leM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=a7UJ3AfC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2eQy8LVVLHT9Wg0ISTbxerUpeukevQVq4U3oUVVT7m4=; b=eVrSZvMMM+/Glkh18yn30mG4hC
	UVKW5Axv0oc2RBHlf6vMWtaY8WIbgDynTmYbenZs37sFYfmNrW0nbGFafl6JxXYnZo+bemyK3fKAg
	SVafbPXmoME09Crg0+By6ZkHWS/ZQuMpTRceF553NPxbPE1jlI8wgnKKtn9klaEsBhkQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTzC-000000000WA-3PEB;
	Fri, 18 Dec 2026 09:10:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTz3-000000000Vt-0MT8
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:10:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8cYBqRyfuT48wrgnARMW13C7/VxXAnEviESwVat0hRY=; b=mZPml/5NUffk5BoWnsqL67YBqA
 leacvO3LTA5LXO2Dhs7pm/8TWJmgKCpHC+81aMpS0eAIKVon7CWCp/7uno+kW1YlKuSySGJTXcWOs
 cjOeAeMtlHCsY9slKjRa5mq2ULlYfY3X+Ye4vO9goQhF5KWTZx5xvPoICvagMhE/uuBA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8cYBqRyfuT48wrgnARMW13C7/VxXAnEviESwVat0hRY=; b=bdeU8leMfZTlYQPsIz9fkxm3P3
 4WjNkvU99LhSVPurfZJctkAlwVXMdzf7O3ATkn8C4LNKUMdtS5dPjZmH8PquT9HrsG/nZ9pT0rLlI
 bu5dg9MYBmIQEOg31A3xHSgpHaRXSOqQ6tS+tsKR7ZO6yF2ZmXRMJ2XsWz75zHXoDs38=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTyy-000000000xL-2gqy for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:10:35 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1378902f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797585026; x=1798189826; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8cYBqRyfuT48wrgnARMW13C7/VxXAnEviESwVat0hRY=;
 b=a7UJ3AfC6nF+0o+/VHHKeOI2+97tKBniDSuvTbz/dSVRAHHqaJQREC/hNWfcdGJYNv
 a5OWmsiGNfpYlCBX/Y3dsJ70MWUW71rMWiKfjcZafb6w+HVDhPM/wrwJawqEM+QDrevq
 KiQHrAt32Jt8Trsm67nUrWHvSC5bSl7WU60sX+mUbkukhsom8RdOBOq4rDeu8mQo61qS
 niXEWiAIA6EAjgt1x0qKOUHeAlEi9H/cGnG3FvtZeQ21K7mTaGGlLiW/I36jzFvUbamy
 5Wm3omxbH4+zjmUAjL/624dNCZzRZL858HnY0QnCULFYkM3hJf3L0VXbiAGdvMulRlLe
 tPxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797585026; x=1798189826;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8cYBqRyfuT48wrgnARMW13C7/VxXAnEviESwVat0hRY=;
 b=R9CDy7JGzJ1LQ6CCF3T9bDqGhIEkZFJAIWbakw1+aA69hTA678jEFS7r5krXpKVUX8
 GQaJ+0ezBgu6sFA4cZ67FijgDvH42BOnem5HZrMvmVkXikg6TRqbjdAoqxN4i0o6tvYT
 I6wExc5TzsdQAtQfoQWecqOY1T5EczIixjpsZoOnU83RkOkBGvbONE47W7wAm9aI9fpd
 92oh8Ah4dQ4YtAss7S9MgtueQJtvfenqburSrTs98SDHZnTJ+Yd0v+Vb1iXjYDaBakPC
 0LEdP462pjy4d+tOhiI4gNwSZMZWlKsjQtwCPiVIt93FcHb3SAKEkRUeHLCjPyW818Fc
 ufyA==
X-Gm-Message-State: AB4q+uE+xdbJR/t0xKyYjCu5lC5eLwEB41RoWmFykaRVR45vHcm4TN5k
 hwQq0YN+HfI824EhzE6Wz7UsVOahUmU+pha68URTZzfMp9QQUwu7iZ/pRhL90bJKg2UV/g4Pv2l
 pBHF4vOXDkOslVS9/lufwELyUPRCquS8K4VUUKru0go2r/u43BwarvzxQjtoRovD6OmZF
X-Gm-Gg: AZFdTZfUDMdyyLvCN1VBxgnFWYeQswIVVZElghL9tBh6cgLLwTYuqZ6Vy7jg3h3DvmM
 Q54XB5YQzFBlBpx4qQ4R4jlR6TvffZsRacH/7csFRLTJ4zFndZQ0PkW+xHXI2sNp+egKmy+fjIg
 18ZbgJNuHtet0W1/D+lHoosfeFYdvC4zjohcpEXreHrVG7z+3HcmFVb6N/W4hrV8j9AQqONi0Fj
 zdDitzPMd8Da9/PF2JSexNKRWPtHe0AoDtEHb1T+bHvaNkQj81KZkglO1CcQA2Y+ynbbajG3LUh
 XMpjid7JscDIt3B09q7/9gfJ/Zx/auLKAreZ/XpU/L2R/FFwG7dwJVIJ994UmnMP8e9hAfMmvcs
 mqGjD5v6jnGbR3IA41/XoJftjx8ymytBjF1s81Wl8LnT/REE9TEzTbhCYka0+VQq0MTfddXhgXM
 ZfZVhnrL1Mm7XHFFbMSSYRlly2HJm+4jlOzwJcbcEoqgeefi5OWwqnN5vAkmxw4KymZ6XDaH/Ly
 GmMj7NG+8RSATk8m9Tn4+gd/6Vw9pQ5I2wrbMDXqB3DC1kCOlqIiyLaAtQTGrQwRqGxeXJhjGUG
 VYHW1FZz+Z9pVKV0hNLbRo+87+rDi2Japa3EzfgRK0jN9bECjuvUcvYN3bYVtVf0sjGT31oHarU
 zBCuQ/+9mh3kfolNRy7c2Wx0sbOWaEkoD8bzd8sCvrcknwn3pVfhmO+xQBbg5YFhPYGy4WIVY6a
 4Hao6No71ocoaWRV0PA3PFoltsnUY9I9AldY+f1A==
X-Received: by 2002:a05:600c:3acf:b0:4bd:9711:25ca with SMTP id
 5b1f17b1804b1-4bda5e83a14mr23203505e9.0.1797585025758; 
 Fri, 18 Dec 2026 01:10:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm377796385e9.15.2026.12.18.01.10.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:10:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:10:24 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
X-Gerrit-Change-Number: 2444
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2444?usp=email>
X-Gerrit-Commit: 3234cf6fdae0eae55b35cd300ff692f16266fb9c
In-Reply-To: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
References: <gerrit.1797454241000.Iacc6096b5765ecbbd2216f4639ad636b9923198d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDU0MjQxMDAwLklhY2M2MDk2YjU3NjVlY2JiZDIyMTZmNDYzOWFkNjM2Yjk5MjMxOThkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9ae0e752e89ce3faf949885e241f1211d491bcb0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTyy-000000000xL-2gqy
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dns: Avoid sign
 conversion warning in dns_server_addr_parse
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2578513996944733302=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2578513996944733302==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3/nw+T6MFQg="; charset=UTF-8

--3/nw+T6MFQg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
444?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: dns: Avoid sign conv=
ersion warning in dns_server_addr_parse
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

dns: Avoid sign conversion warning in dns_serv=
er_addr_parse

We need to cast this at some point before memcpy=2E

Use las=
t_colon instead of first_colon since the rest
of the code above it does=2E =
We can only reach this code
if they are identical so it doesn't change the =
behavior=2E

Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d
Signed-of=
f-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2444
Message-Id: <20261216211107=2E610-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/m=
sg42749=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M =
src/openvpn/dns=2Ec
1 file changed, 2 insertions(+), 11 deletions(-)


  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/44/2444/2

d=
iff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec
index 8c6fd97=2E=2E14=
67aae 100644
--- a/src/openvpn/dns=2Ec
+++ b/src/openvpn/dns=2Ec
@@ -58,11 =
+58,6 @@
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__=
)
-#pragma GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conv=
ersion"
-#endif
-
 bool
 dns_server_addr_parse(struct dns_server *server, c=
onst char *addr)
 {
@@ -88,7 +83,7 @@
             {
                 retur=
n false;
             }
-            copylen =3D first_colon - addr;
+     =
       copylen =3D (size_t)(last_colon - addr);
         }
         af =3D =
AF_INET;
     }
@@ -103,7 +98,7 @@
             {
                 return f=
alse;
             }
-            copylen =3D bracket - addr;
+            =
copylen =3D (size_t)(bracket - addr);
         }
         af =3D AF_INET6;
=
     }
@@ -149,10 +144,6 @@
     return true;
 }
 
-#if defined(__GNUC__) |=
| defined(__clang__)
-#pragma GCC diagnostic pop
-#endif
-
 bool
 dns_domai=
n_list_append(struct dns_domain **entry, char **domains, struct gc_arena *g=
c)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2444?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchse=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iacc6096b=
5765ecbbd2216f4639ad636b9923198d
Gerrit-Change-Number: 2444
Gerrit-PatchSet=
: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>

--3/nw+T6MFQg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2444?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">dns: Avoid sign conversion warning in dns_server_addr_parse<br><br>We n=
eed to cast this at some point before memcpy=2E<br><br>Use last_colon inste=
ad of first_colon since the rest<br>of the code above it does=2E We can onl=
y reach this code<br>if they are identical so it doesn&#39;t change the beh=
avior=2E<br><br>Change-Id: Iacc6096b5765ecbbd2216f4639ad636b9923198d<br>Sig=
ned-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2444<br>Message-Id: &lt;20261216211107=2E610-1=
-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openv=
pn-devel@lists=2Esourceforge=2Enet/msg42749=2Ehtml<br>Signed-off-by: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/dns=2Ec<br>1=
 file changed, 2 insertions(+), 11 deletions(-)<br><br></pre><pre class=3D"=
blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/44/2444/2<=
/pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/src/openvpn/dns=2Ec b/src/openvpn/dns=2Ec</span><br><s=
pan>index 8c6fd97=2E=2E1467aae 100644</span><br><span>--- a/src/openvpn/dns=
=2Ec</span><br><span>+++ b/src/openvpn/dns=2Ec</span><br><span>@@ -58,11 +5=
8,6 @@</span><br><span>     return true;</span><br><span> }</span><br><span=
> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC_=
_) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span> bool</span><br><span> dn=
s_server_addr_parse(struct dns_server *server, const char *addr)</span><br>=
<span> {</span><br><span>@@ -88,7 +83,7 @@</span><br><span>             {</=
span><br><span>                 return false;</span><br><span>             =
}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            copylen =
=3D first_colon - addr;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            copylen =3D (size_t)(last_colon - addr);</span><br><span>  =
       }</span><br><span>         af =3D AF_INET;</span><br><span>     }</s=
pan><br><span>@@ -103,7 +98,7 @@</span><br><span>             {</span><br><=
span>                 return false;</span><br><span>             }</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            copylen =3D bracke=
t - addr;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  copylen =3D (size_t)(bracket - addr);</span><br><span>         }</span><b=
r><span>         af =3D AF_INET6;</span><br><span>     }</span><br><span>@@=
 -149,10 +144,6 @@</span><br><span>     return true;</span><br><span> }</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if def=
ined(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-</span><br><span> bool</span><br><span> dns_domain_list_append(struct =
dns_domain **entry, char **domains, struct gc_arena *gc)</span><br><span> {=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2444?usp=3Demail">change 2444</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2444?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: Iacc6096b5765ecbbd2216f4639ad63=
6b9923198d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2444 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"=
display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>

</body></html>
--3/nw+T6MFQg=--


--===============2578513996944733302==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2578513996944733302==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2578513996944733302==--

