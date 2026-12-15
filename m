Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2E2606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hZEYxa+L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PjFB3jEu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bPvdOOPV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MFEKcAwW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rV0HnQWTOytkl8S0OGM9l0N0d2ewiWlcHCHiujGiBXY=; b=hZEYxa+LzQ+WAOr7ac/lkWIvnB
	KdSjvHtE36VLMTxJln20LGZaMTVQWSp3ax47uV0KJV7nhCITWo85jnUOURydUOGIkr3aGGfGlSXL0
	aLc5pVuPDUX7NVNsNO4ehx3Q9DknmCJh2dcaZ+j+kBis/AFV8uVsaMt4CBOIV1/2ggiM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdbaH-000000004Lt-364j;
	Tue, 15 Dec 2026 23:05:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdbaG-000000004Li-3tRh
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 23:05:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GPsADFKn5pHQNE5ge+syUBDyapdrkD67yTCK3VRbT44=; b=PjFB3jEuAGemRDnX80xZMfSjZ/
 uwXz7kQvfQ0hx3b1MPLsaLNH2mL41C9DDxmREpIAVdo2DlEN/khUeFIUiO/iA1tEs2Mw/+ldWtbMc
 OB7RKXD0rCdAwsjT1qNP8zRFKvzFkzSjDHujFKN7S0spzoZHangRaQ/UWFAczHYZ8vrY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GPsADFKn5pHQNE5ge+syUBDyapdrkD67yTCK3VRbT44=; b=bPvdOOPVAgUQGTTvTReTepGdj7
 z8Q+oA9uQBJuGjB8iHeI6PDLprog1VeuS3fkpD0y1bJ7fDpMRifW7Z7wbG8Jot1A+jTwT7yWDhAiw
 KIjf9XoZwfSOsHmXYIMRfaw+SmoVgGL5hPWUNbWxymFnOHiztA4aIp71R14lgZh5wHaY=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdbaC-000000002Pj-3IUy for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 23:05:24 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so12631205e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 15:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797375914; x=1797980714; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GPsADFKn5pHQNE5ge+syUBDyapdrkD67yTCK3VRbT44=;
 b=MFEKcAwWxa6xNkzacTrF044Lq4sENu3EeS0UL2uyuQHKQt17Obde7tY7wGHB3dxDHS
 JhWizy0KWWI/ZOq3Wzg5Q5E2N7eSD+O65Qo4/2h5SICjXnTqEdxRR3LbfIz9cmjvaWIf
 +Hm6bG4pqcMPfZY27cuUO+neCJbCRVv3dT+IGtC8IQ+AFQ14hoKUgvfzBYtEzXDrH1ed
 dEDt3yP0SKevqDZxV+XStfUZ/TVYWx8OkJeNREVj1oMDmEOe8/DOB5Ib+s4EjjrrVg3M
 eXreDhihAvy76mFz0wsjFwUOnt+neFeLoB2K82WVOOMghguUQI29RF5rS1Kg+xKUD/Lu
 FaPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797375914; x=1797980714;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GPsADFKn5pHQNE5ge+syUBDyapdrkD67yTCK3VRbT44=;
 b=ZkU87HWB3Ja91aN82DybPujyQDLXxmFdWMt5DqmyoQYbhKS3FL1H26v5mA97jgCgUD
 PoEIj9K2K9ewkRYastgRzrv6bg0lS06Y0pI4f809cGt7gkQ9cG3Van8auIYTVlCAjV4f
 w8Tpr+G3vXHCYg0bGFeRpEJxhbx8LpzSMMdI7zg4a5+jTkBCA72qyMzz3BtUM/2FGKp3
 IIRq6qDPCW2Ds9n/6ZLQ+N1LxPvCksGncpxN9xJkBmcGmZNw8+lUGMMOp3rm9FG1TFnd
 LM/etT5f7XUjrq6ibQehqNLR0X1R+akjt1wQNLwGMwmujgA0QqjsPFUiCAn0WI8llVYz
 Y93w==
X-Gm-Message-State: AB4q+uGrcv2DC7CP8aEeIdBLpSnCOmUuMo0/Xz6CpXadWMrgb424Klys
 UqhvUYHCZN/Qglh6qguQfAjzCO8spvqm4UDO9Sg3C4AatCe0e9yc52ZtSm+jKpycBU8kJrIDoI+
 iNAlQzAcZFYW37f8fD880sY/2TjZCjzfVyO3Vtp9QzfvzsV7euafflDre24VzEyBv7C32CILKOf
 f5lE93/A==
X-Gm-Gg: AZFdTZc3YpK/8dGDQqCVoF5RB1Z1XxAybGYvcI1RwRK2+U1JdwnW7x89pv3GbxumVrN
 wMPOX2bP8SG+p8TH3AESExeyj0MrIbiAhIlQ3gM25Txn1CDs1/LyqH6NXMNLpQJi5Zwt4pK5KuV
 Xax4q5klLnzFQpV2WtRz2HPCXjVwAP1z+/+NuNuYRqHZ+zwVUaOsl/U5GaHjjZ4ixjR+MQyCkrL
 B2YKBWcz3iB973C2wClSCbKzTRte6lDANue+bK8Npw6Vn3UJyTBdQyeozTy+Y2Ro82+wFqQ3197
 lB3wt0HkFW680ZJP161X+BLHCiZa6Rf6m/Qqjs4MxbQG61kZRcFi0Ym++FuhPJCNQuqIZgnhRLb
 tevZLiSFxz2/6EOEQfgsCR4XOn7U66kbQekx/H/0M1MMx9m2X6cKk2E2S7AvB6dzk7/qn8cg+J7
 9JCFoUGIeM8T/riIH9KFREEYA+xhzDtBeyZetr+iZzqCjRqvGMuWsjE5aospx+fQQPBjEYK+6oB
 +yGpPd2o5wlZPO94PWY37CBYhB5m/VG06N2d8G3Cny0ehUqxJ4mfAZPYFzgHkgDwGjzUdNN/CAk
 AyD9t7XaDOq/rvA3YkVZ5a0E//t1b1Uq//1OuSTeuJCqMscJeHjGhGqVXLeIQ6sc3yuavE0qk/F
 IG/abx51h0/AljJJstKVjIJ417dsXheEG2BGTYzYS7zU4QWmc77h2/qPl5RVxpZWWR7kjIcY5LL
 40ShGPic8vb3yT+CBit0lMOub46L5Ue9JDGLiT43bSWzT9HSllAXOqBrvoQEQ=
X-Received: by 2002:a05:600c:83ce:b0:4bd:8ecf:55b1 with SMTP id
 5b1f17b1804b1-4bd936ba098mr7819145e9.24.1797375914104; 
 Tue, 15 Dec 2026 15:05:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9281acbasm14487975e9.2.2026.12.15.15.05.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:05:13 -0800 (PST)
X-Google-Original-From: "Laptops (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 23:05:11 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib8f602f1fa27140e4938fea273b58de5fdfbbebf
X-Gerrit-Change-Number: 2036
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2036?usp=email>
X-Gerrit-Commit: ead19a7006c06e21ef6b395d93955b8c09e5f62a
In-Reply-To: <gerrit.1793032811000.Ib8f602f1fa27140e4938fea273b58de5fdfbbebf@gerrit.openvpn.net>
References: <gerrit.1793032811000.Ib8f602f1fa27140e4938fea273b58de5fdfbbebf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDMyODExMDAwLkliOGY2MDJmMWZhMjcxNDBlNDkzOGZlYTI3M2I1OGRlNWZkZmJiZWJmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d3cb379a8d247bfb2cc59318bba97a792da23fa5-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdbaC-000000002Pj-3IUy
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: GHA: build buffer.c
 with -fbounds-safety on macos-26
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Laptops \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: jeff@incrediblybased.co, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Laptops \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8694208144558878272=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8694208144558878272==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="L5bLDjSZ25s="; charset=UTF-8

--L5bLDjSZ25s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

H=
ello Arne Schwabe, Frank Lichtenheld, 

I'd like you to reexamine a change=
=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=
=3Demail

to look at the new patch set (#3)=2E


Change subject: GHA: build=
 buffer=2Ec with -fbounds-safety on macos-26
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

GHA: build buffer=2Ec with -fbounds-safety =
on macos-26

Pass --enable-fbounds-safety to configure in the macos-26 jobs=
, so that
the -fbounds-safety annotations in buffer=2Ec and buffer=2Eh are =
compiled
and checked by Apple clang in CI=2E The compiler on macos-15 does =
not
accept -fbounds-safety, so those jobs leave it off=2E

Assisted-by: Gro=
k Bot (model not disclosed by the tool)
Change-Id: Ib8f602f1fa27140e4938fea=
273b58de5fdfbbebf
Signed-off-by: Jeff Bindel <jeff@incrediblybased=2Eco>
--=
-
M =2Egithub/workflows/build=2Eyaml
1 file changed, 5 insertions(+), 1 del=
etion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/36/2036/3

diff --git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/wor=
kflows/build=2Eyaml
index 1dc87f5=2E=2Ec6b8c72 100644
--- a/=2Egithub/workf=
lows/build=2Eyaml
+++ b/=2Egithub/workflows/build=2Eyaml
@@ -251,6 +251,10 =
@@
             cflags: "-O2 -g"
             ldflags: ""
             conf=
igureflags: ""
+          # The compiler on macos-15 rejects -fbounds-safet=
y (fork CI run
+          # 49328609363), so only the macos-26 jobs enable =
it=2E
+          - os: macos-26
+            fbounds: --enable-fbounds-safe=
ty
 
     runs-on: ${{matrix=2Eos}}
     name: "${{matrix=2Eos}} - ${{matri=
x=2Essllib}} - ${{matrix=2Ebuild}}"
@@ -274,7 +278,7 @@
       - name: auto=
conf
         run: autoreconf -fvi
       - name: configure
-        run: =
=2E/configure --enable-werror ${{matrix=2Econfigureflags}}
+        run: =
=2E/configure --enable-werror ${{matrix=2Efbounds}} ${{matrix=2Econfigurefl=
ags}}
       - name: make all
         run: make -j4
       - name: configu=
re checks

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/20=
36?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpat=
chset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib8f6=
02f1fa27140e4938fea273b58de5fdfbbebf
Gerrit-Change-Number: 2036
Gerrit-Patc=
hSet: 3
Gerrit-Owner: Laptops <jeff@incrediblybased=2Eco>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--L5bLDjSZ25s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Laptops <s=
trong>uploaded patch set #3</strong> to this change=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=3Demail">View Change</a></=
p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;">GHA: build buffer=2Ec with -fbounds-safety on macos-26<br><=
br>Pass --enable-fbounds-safety to configure in the macos-26 jobs, so that<=
br>the -fbounds-safety annotations in buffer=2Ec and buffer=2Eh are compile=
d<br>and checked by Apple clang in CI=2E The compiler on macos-15 does not<=
br>accept -fbounds-safety, so those jobs leave it off=2E<br><br>Assisted-by=
: Grok Bot (model not disclosed by the tool)<br>Change-Id: Ib8f602f1fa27140=
e4938fea273b58de5fdfbbebf<br>Signed-off-by: Jeff Bindel &lt;jeff@incredibly=
based=2Eco&gt;<br>---<br>M =2Egithub/workflows/build=2Eyaml<br>1 file chang=
ed, 5 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/36/2036/3</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/build=2Eyaml=
</span><br><span>index 1dc87f5=2E=2Ec6b8c72 100644</span><br><span>--- a/=
=2Egithub/workflows/build=2Eyaml</span><br><span>+++ b/=2Egithub/workflows/=
build=2Eyaml</span><br><span>@@ -251,6 +251,10 @@</span><br><span>         =
    cflags: &quot;-O2 -g&quot;</span><br><span>             ldflags: &quot;=
&quot;</span><br><span>             configureflags: &quot;&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+          # The compiler on ma=
cos-15 rejects -fbounds-safety (fork CI run</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+          # 49328609363), so only the macos-26 jobs=
 enable it=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
    - os: macos-26</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
           fbounds: --enable-fbounds-safety</span><br><span> </span><br><sp=
an>     runs-on: ${{matrix=2Eos}}</span><br><span>     name: &quot;${{matri=
x=2Eos}} - ${{matrix=2Essllib}} - ${{matrix=2Ebuild}}&quot;</span><br><span=
>@@ -274,7 +278,7 @@</span><br><span>       - name: autoconf</span><br><spa=
n>         run: autoreconf -fvi</span><br><span>       - name: configure</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        run: =2E/configu=
re --enable-werror ${{matrix=2Econfigureflags}}</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        run: =2E/configure --enable-werror ${{m=
atrix=2Efbounds}} ${{matrix=2Econfigureflags}}</span><br><span>       - nam=
e: make all</span><br><span>         run: make -j4</span><br><span>       -=
 name: configure checks</span><br></pre><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=3Demail">change 2036</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2036?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:n=
one"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Br=
anch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib8f602f=
1fa27140e4938fea273b58de5fdfbbebf </div>
<div style=3D"display:none"> Gerri=
t-Change-Number: 2036 </div>
<div style=3D"display:none"> Gerrit-PatchSet: =
3 </div>
<div style=3D"display:none"> Gerrit-Owner: Laptops &lt;jeff@incred=
iblybased=2Eco&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>

</body></html>
--L5bLDjSZ25s=--


--===============8694208144558878272==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8694208144558878272==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8694208144558878272==--

