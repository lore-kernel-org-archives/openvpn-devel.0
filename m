Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F735606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ViRfjNZc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Auryu0ul;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Wb0Amqc6;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ZE2VF8Nf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=hth/Xuor12x3lqA289WUdVYCMNkP5jSXkT75vsTdIvk=; b=ViRfjNZcPrcNCVA+iewOAPT1nP
	D2MvOJwdowWv5exi4rrzLhVqETnTIWbpFkiS/pBqpcYkO5VhC1oMIfjAz1cvwk6V/965mJ5/TbV0h
	pLX7LDQfRWwVnwfVuWEwq8WMhRYL/Jg3B9plSrWVjs4Ka4+dtR3hNskwANDyUy7RpWLk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiOXC-0000000080m-24g7;
	Tue, 29 Dec 2026 04:10:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiOXA-000000007zm-3KCf
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 04:10:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AOm/zF592+lTRfYzc2lVXMNwB1tiEBkYy+AfihoYTxY=; b=Auryu0ulZcw4xkTkTSMV7n98uo
 TwUSdJ8TEaTxIy5dL8MUy65ofyVYeYC9BqlTmg8USwsNnnWHPLn55FJu98srz773p0HjX8ohZGg9w
 sd915qD38QODtYt9cQJSc29jJ6jSLWSBJhbDD9sPCtED2YHEJHqGGMzXtYAI0VhIWxas=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AOm/zF592+lTRfYzc2lVXMNwB1tiEBkYy+AfihoYTxY=; b=Wb0Amqc6TtgkBENiNSBsFz8mVZ
 +caS/jdSoKht52N6JQhhqjZCLwHw/LoAsBHu44/uUK4L2y/dnQEjLg9s7RSTrwI4p8h07M/thanOX
 txVxYVPrYZzZy8R7rMA2EbrqisIR0gyR3W4B+CuccR/wi1Ii6Fusn0l7tV0bT7V1tMww=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiOX8-000000004a6-42fX for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 04:10:00 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so3287152f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 20:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798517392; x=1799122192; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=AOm/zF592+lTRfYzc2lVXMNwB1tiEBkYy+AfihoYTxY=;
 b=ZE2VF8Nfs+Cjw6qmW5fPYGCpTr/eYaKbZcBT9CBMGfxiQjzVvuRAfe6gKzUywakxOd
 TAIkl2jtD58zXM3Gd8bxFpKzXNSltXMcBggBE4dOz3OPQuFvhSV3CqW07AdHh7+SZ4q9
 Fn/wO+/Ybh2CPOZ4141dIshQNeRmXGAYRoVNeXQy1GI/d+t1YNOZI001R/s7CzriedAx
 RGDjn89ByDZslS2ugL5erR50t/txX24hB1YN1IfxTu36KfDcRjRXmi9cLin7ORjFsN6H
 +eBBwQt6D20dbnYGISrHS0YAY8jKxHh3YfkDyR6bHdmdfFe/88x7kvptiBP7hxBAco1P
 3YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798517392; x=1799122192;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AOm/zF592+lTRfYzc2lVXMNwB1tiEBkYy+AfihoYTxY=;
 b=ie6yNFY2wpbSGwpOCOUI+dfImLlnVxZ6ml/kpAj+WCP3hlHtPKQE7ntAtJdb0AER7l
 plnoSw2+fin7q0g8Srp9Ieih3OurQ2Ob9VY4+SiQOAgFhRx6LYB0KZcJ8H6xpct1H+7j
 BRrQ6KKo1ybI/IuIDqfjR9kIj3yMYkUaSEs9CZh/3nJbADt3KVl9uZROV7Qny0Lqy5OW
 242cO7b1ux7ABaeCq6cypjWjsCyLA2vJWxDdR2EMZGaIF5XdR+VyqgauB5TazxGYybGU
 Jej8vyCD5AJ+oYNuYgMNSS8XWlpMtIRYVQ86/kzRDtrGFmslVdDzvJeFEXttbW9VMrdQ
 3giA==
X-Gm-Message-State: AB4q+uHkCyr8vH2Yot3UGqApyzTD999xXPHozJV6RHvdIGR3cI0MERH/
 48KTxc/Xbre3bRxRI5V6/+k8vZ+YQ90CJOmyCG2eC6jfsccU96vHoKuoP8pICyMq6oUfmJf5v6d
 /8TlWNb/DOKejQ5pQ6Yf+3NGvPSw3juUmQvv+E/adm98dXtuQ2hCvg0CQcwTyPHrDGgliB4w0uL
 P05plEpg==
X-Gm-Gg: AZFdTZcNW/bjsivyENnQVZdf6bhrOfDIKSxnGi8kpzScRI0AJh1DgE3MPv1u8M36Ypz
 fNDvXyGR0f+rLnnUv1DJVpSXyfapaT1Czb/cm062Jju4dyXTcUnW1sLQSJYSegxtimzGB0LupKo
 e8aT89n5T4AuldI9vnyybUrvkxeaQ6q+fIiW5Y5Xm+Xaewr9kFpAgxf5VdR98vdoQGikFjXaKhG
 K8NT3JP8mwEidftmIvLKE2L+I82ae26dAjxQkbbQKxyQ+liMAHjaR8Q9uBKpcyZEgMR+x9oTEIO
 deVOrv+0cdDZpAc1erGKayg670QbslWZrhMnfHlfbaQi7MIAZxDSSL4a1eMlIgL+bAVdaKQl1ad
 UcI3Ku4niij7Rvwcsz5H7KcewIFg1qUL/mUYGAo7GKzZ2En5PAmO1ie7C52pn+lkVPQoR4oPqqY
 asRubnZCVKBMYF9rbLnKIK903vw9ILNKF3lwFj3NtcBqE9VVKyLOk+YdhYdlkzLvr4EpnBhfdG3
 ifqarTT9QJQKCILPVWHVuhYdZ4SFzauPiTDfD/yf+V6tUdjFKkoh3j5eO8IdTbx+iNtD1ONoyzc
 XsVSHopc56G+zU70vK/7oNAgkMS6fvYge7ETClfHCI+UDIDLAgtAUvF3TZPDUE/tCEegcDtm5s2
 z6ksz+JIZqrRYd7K5nfD5VzdHICd/7vdbVaZI+hsZZ3ve5hqDZyQmxb2tMUNbxqSexTEcWn0vA/
 C0/gfUJDDs1uZv3xF1F3jOjdCXooEKwGjNgdw2Kw==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id
 ffacd0b85a97d-4f042fa8e31mr31761064f8f.3.1798517392260; 
 Mon, 28 Dec 2026 20:09:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm42403657f8f.10.2026.12.28.20.09.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 20:09:51 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 04:09:51 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I268c6b1221ec8835f807eb752c555936eac2a804
X-Gerrit-Change-Number: 2502
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2502?usp=email>
X-Gerrit-Commit: 2a5cbcb99f377ef2b32ebee2dd76383ba5217d25
References: <gerrit.1798517389000.I268c6b1221ec8835f807eb752c555936eac2a804@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NTE3Mzg5MDAwLkkyNjhjNmIxMjIxZWM4ODM1ZjgwN2ViNzUyYzU1NTkzNmVhYzJhODA0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <71876cccb1c75b13db5ea156154991ad820621f1-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiOX8-000000004a6-42fX
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: lladdr: check the
 number of parsed MAC address octets on Linux
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Name of user not set \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: mike.heavenearth@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2973712483683290212=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2973712483683290212==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L5Bs6lkCfxg="; charset=UTF-8

--L5Bs6lkCfxg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2502?usp=3Demail

to review the following change=2E
=


Change subject: lladdr: check the number of parsed MAC address octets on =
Linux
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

lladdr:=
 check the number of parsed MAC address octets on Linux

set_lladdr_linux()=
 ignores the return value of sscanf()=2E If parsing
stops early, the functi=
on can pass uninitialized stack bytes to
net_addr_ll_set()=2E The Linux bac=
kends may format those bytes when
logging the address or preparing the inte=
rface configuration=2E

Zero-initialize addr[] and require all six assignme=
nts to succeed=2E
Log a warning and return 0 on a short conversion without =
calling
net_addr_ll_set()=2E set_lladdr() then skips the success message,
m=
atching the failure convention of net_addr_ll_set() and the
ifconfig backen=
d=2E

Assisted-by: Google Antigravity
Change-Id: I268c6b1221ec8835f807eb752=
c555936eac2a804
Signed-off-by: Mike Zhang <mike=2Eheavenearth@gmail=2Ecom>
=
---
M src/openvpn/lladdr=2Ec
1 file changed, 7 insertions(+), 2 deletions(-=
)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/02/=
2502/1

diff --git a/src/openvpn/lladdr=2Ec b/src/openvpn/lladdr=2Ec
index =
43480f1=2E=2Ee2166f5 100644
--- a/src/openvpn/lladdr=2Ec
+++ b/src/openvpn/=
lladdr=2Ec
@@ -17,9 +17,14 @@
 static int
 set_lladdr_linux(const openvpn_n=
et_ctx_t *ctx, const char *ifname, const char *lladdr)
 {
-    uint8_t addr=
[OPENVPN_ETH_ALEN];
+    uint8_t addr[OPENVPN_ETH_ALEN] =3D { 0 };
 
-    s=
scanf(lladdr, MAC_FMT, MAC_SCAN_ARG(addr));
+    if (sscanf(lladdr, MAC_FMT=
, MAC_SCAN_ARG(addr)) !=3D OPENVPN_ETH_ALEN)
+    {
+        msg(M_WARN, "C=
annot parse --lladdr as a MAC address");
+        return 0;
+    }
+
     r=
eturn (net_addr_ll_set(ctx, ifname, addr) =3D=3D 0);
 }
 #else /* TARGET_LI=
NUX */

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2502?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I268c6b122=
1ec8835f807eb752c555936eac2a804
Gerrit-Change-Number: 2502
Gerrit-PatchSet:=
 1
Gerrit-Owner: mike=2Eheavenearth@gmail=2Ecom
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>

--L5Bs6lkCfxg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>mike=2Eheavenearth@gmail=2Eco=
m would like Arne Schwabe to <strong>review</strong> this change=2E
</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2502?usp=3Demail">Vie=
w Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">lladdr: check the number of parsed MAC addres=
s octets on Linux<br><br>set_lladdr_linux() ignores the return value of ssc=
anf()=2E If parsing<br>stops early, the function can pass uninitialized sta=
ck bytes to<br>net_addr_ll_set()=2E The Linux backends may format those byt=
es when<br>logging the address or preparing the interface configuration=2E<=
br><br>Zero-initialize addr[] and require all six assignments to succeed=2E=
<br>Log a warning and return 0 on a short conversion without calling<br>net=
_addr_ll_set()=2E set_lladdr() then skips the success message,<br>matching =
the failure convention of net_addr_ll_set() and the<br>ifconfig backend=2E<=
br><br>Assisted-by: Google Antigravity<br>Change-Id: I268c6b1221ec8835f807e=
b752c555936eac2a804<br>Signed-off-by: Mike Zhang &lt;mike=2Eheavenearth@gma=
il=2Ecom&gt;<br>---<br>M src/openvpn/lladdr=2Ec<br>1 file changed, 7 insert=
ions(+), 2 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/02/2502/1</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src=
/openvpn/lladdr=2Ec b/src/openvpn/lladdr=2Ec</span><br><span>index 43480f1=
=2E=2Ee2166f5 100644</span><br><span>--- a/src/openvpn/lladdr=2Ec</span><br=
><span>+++ b/src/openvpn/lladdr=2Ec</span><br><span>@@ -17,9 +17,14 @@</spa=
n><br><span> static int</span><br><span> set_lladdr_linux(const openvpn_net=
_ctx_t *ctx, const char *ifname, const char *lladdr)</span><br><span> {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-    uint8_t addr[OPENVPN_=
ETH_ALEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8=
_t addr[OPENVPN_ETH_ALEN] =3D { 0 };</span><br><span> </span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    sscanf(lladdr, MAC_FMT, MAC_SCAN_ARG(a=
ddr));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sscan=
f(lladdr, MAC_FMT, MAC_SCAN_ARG(addr)) !=3D OPENVPN_ETH_ALEN)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        msg(M_WARN, &quot;Cannot parse --lladdr=
 as a MAC address&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span>     return (net_addr_ll_set(ctx, ifname, addr) =3D=3D 0);</span><br=
><span> }</span><br><span> #else /* TARGET_LINUX */</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2502?usp=
=3Demail">change 2502</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2502?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I268c6b1221ec8835f807eb752c555936eac2a804 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2502 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: mike=2Eheavenearth@gmail=2Ecom </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--L5Bs6lkCfxg=--


--===============2973712483683290212==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2973712483683290212==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2973712483683290212==--

