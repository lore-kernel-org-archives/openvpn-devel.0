Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE58606A684
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TsyVdgmA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZLgAXxue;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lhOl0zW/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=f8IaIWT5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rd9n9tzd7K6MBSm27KKDJw6XBU4gVtejhGwyo+vYR8Q=; b=TsyVdgmAIZxmSq5IuJ4/r1MITj
	V2CAo4Sx1ZDTMtyXiJmCOqUPKwwEpHa91DRwXEmz+tp2wY6u63kSdyFdLgeNmtJwddcr5hWe0Abvq
	ctCL1qORGjQYJdsMRqGj+NV5QtO5s2T8WoK5fwtwtShNmV9vPCfaKfOEYLt8+UQ/zQMY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiteI-0000000078K-2T1x;
	Wed, 30 Dec 2026 13:23:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiteH-0000000078C-2jxt
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:23:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HBlOXr2dtjNJ0leV/aP1+loMR/SCpqt+YEb+u8kvMZg=; b=ZLgAXxueGrYFKky3nc8S+dtmqI
 48F6p5pDlA1gTsei9fCIyP0Hx80nhFUzVnQYSSRZYKpDwYMkENrXnFU/2q4wjLM876v0RkGGqafCP
 Y22RsiwYXFyhOG/KYUrri1LfTv4PI2naAXNjGmNn6Vejyi4SzdOCW/4nJtE/gxiNqD4w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HBlOXr2dtjNJ0leV/aP1+loMR/SCpqt+YEb+u8kvMZg=; b=lhOl0zW/9FVzIpfmWTnArBDxOT
 tgItmLR/Tv8bvA871Luk14ZzpZ8BxEBO8bZRiF5rbcsis5e9JwnOByEOHbzLLw8w7BG64JSVZmrtz
 OXAIVvplKwMnv4T/Yx/N6Qd1t7fWXI725qVSlTBd2ITumSKlrYBBNQVNdfDjZ7Ou4Xjs=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiteG-000000002eu-0D42 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:23:25 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4f1506ad89cso2382423f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 05:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798636997; x=1799241797; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HBlOXr2dtjNJ0leV/aP1+loMR/SCpqt+YEb+u8kvMZg=;
 b=f8IaIWT5W16/KN4Ql4us6J2JfBnFQ6MCgZcpG3iC4R3QvEKfwht29wISW4afWzKRKG
 o7bLgjsSg30Va4MW71J1B6hiyxMp7/Kb3HH82k+YCNjO9TLX2M/9gz1wVcDBk68GeXsN
 oiBJyaaVEXvSYWk2KfwVkcZxVeC7K4cs1L7Yx5F2qcl8PIvZbSnBm9EElMhmk0CaRvic
 sEJIP3sPexCVLIs+hznyhzOAYjL3FFYkUVbJdwZ8y4otWRFyQwAw5xTdB3VkBdgzu4PU
 RcCnyETXwwzDCy8Ex7s/Gq1mnMarKzpI8Q/EbgIzl3EccCAJ1J9os9NxmLb0WMCHsA4q
 mp9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798636997; x=1799241797;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HBlOXr2dtjNJ0leV/aP1+loMR/SCpqt+YEb+u8kvMZg=;
 b=GKs9C3s8nYY9JTSmaAOxOoeHh7AwevXWbJ0hA4BV8gPVn9DsU0hJn8rZKGvk3Zor1S
 LGs7TFLW1G0DJr21wzrwPoqG8ZqjbOviZ4gCm0FtqrjKmJjwH0V1n21aQkp57EngeDBd
 6fuVMFzcAfvu0F7n7ACFi953n0rEaowfCq4YL/m5CoSlKpzJgIMMllztqKWgshURlHuk
 ajO4VePY8Q9DtOUu/Qb6enAqN93O+h/6cChjh0r7THWs9dVex3inaGRMUDOpDYPjqVUl
 faPiuUjYaZ5hi2RQrngRhfiPqoRtXWa+NmT3BKLeCF8STaPiIBwHO4alD8hnf1HoObly
 maZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHM5XlR8UZ2jd+Ru2sudSI4W7uWMZyJ8gkLfYcw0yUzXMLH0C+PmbYoIcg7cYf9NOdhzXDzq4X3dtrMnMYW@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGYLgRz/sNSBaBdtV7YfJnAwo2XAHLe6Ta7JmXasAvzMA39CIrd
 q5Z4HCnEGNPnr2ipqSb9covBcqQ5bD1JcqEcZL+X1bheM6LZaRqxCmfSUrnNzLu7IcfGiEt8Q+3
 1Dz3YwPnEcF+kHmS/n+REjqImR8qJiWncrkK1WdJvM/SHtODOopxot2RQ5Xcs2Pdin/k9p9GXfD
 KODyo5Hg==
X-Gm-Gg: AZFdTZeYcREpa68xNy6Fwf8FNSXIWpCNlqGTUh0llt0OukFJb25aDBkVuJ2//R3RAX1
 3GCXpjPnTJ9V241SmcGOD4oHte21YNpFHSsErbKuH3JHSGUQ+vBYfvWKx0gXermwvZ9+yYgle7k
 +Jkc9hU5pDRiwcO39fEJDlqRO06HtzOTjQESGl0Of6lvR8QfBQfIx27V3xI7/+Z86KVQedvg+4N
 Ja3Ah8DOoGHTQtKFqvGi/QoCXYMy6/Yw3UdMUZHn7pp8iMyTQtN5n9cQ1ULOnf4+VlhcvH7zITH
 D/xMlws4fzbYgjpg8edhSCVUHF7PON1eg2lKO/ZEBy4NWkJV0MXeGOMqo2W9mQDUMcpEU6ntQIq
 LUzrYxnh9rNNFC/hYp4gf90+Xtl0uoMBkCsF9QBvZPSoTdCqNqdS/iyrWq7l29QHfqikkKWZ6GP
 DyFP/jA5eX4Y0Ap0cdpQcdY2G0ERhuNayTnNnrq8O7rJhfAnY3DskTpptDU5On9vzkSBTcJhcFa
 cFI4/I0115XIOzn9vlYsf51XIUTG+XPwIHczzhIGrgoByP1mi5qrCJVAtYUxmt/UbHsGj44fMTS
 TJiG4rIj0XzQgTmB2duLVZ+UsonCRS79+9BrkHQ0mhSi5Gx2s0CoqUW+x1qSZTjYl9WGGafF3Hk
 CkN5ef0GPfzQgFQ5EsMCL+tp0ItY9FxJu/c7qzLXyx5fl6RS8HpPr1WaACEQIoFJtgoukFX10lT
 fZVzr/1fYhxxiDU4mFCm7LmLoXfv8KMuTlQ+NBJA==
X-Received: by 2002:a5d:6608:0:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4f00dc052a4mr34655529f8f.30.1798636997159; 
 Wed, 30 Dec 2026 05:23:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm60579060f8f.31.2026.12.30.05.23.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:23:16 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 13:23:15 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: 3b1090a9565f8d60d390d0c3cc20e62d01c19d93
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 13:23:15 +0000
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <355d3923e6fcbe6d6c52201895aef1d2dc466606-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiteG-000000002eu-0D42
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tls-crypt-v2:
 default to force-cookie
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0038101889966863856=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0038101889966863856==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HbjAlfS9dLU="; charset=UTF-8

--HbjAlfS9dLU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Steffan Karger has p=
osted comments on this change by Steffan Karger=2E ( https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2511?usp=3Demail )

Change subject: tls-crypt-v2: defa=
ult to force-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E


Patch Set 2:

(2 comments)

Patchset:

PS1: 
> Look good but I thi=
nk you should make compat-version 2=2E5=2E [=E2=80=A6]
Good point, done=2E =
compat-mode 2=2E5=2Ex or lower now defaults to allow-noncookie, unless forc=
e-cookie is explicitly set=2E


Patchset:

PS2: 
Now also with compat-mode =
support=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2511?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iaecdd=
aa5e7a16e3058f77d8d9417c2caae468168
Gerrit-Change-Number: 2511
Gerrit-Patch=
Set: 2
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn=
-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 2026 13:23:15 +0000
Ger=
rit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>

--HbjAlfS9dLU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger has posted com=
ments on this change by Steffan Karger=2E</p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View Change</a></p><p>2 comm=
ents:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;">=
<li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4p=
x;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?tab=3Dcommen=
ts&amp;usp=3Demail">Patch Set #1:</a> </p><p><blockquote style=3D"border-le=
ft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Look good but I think=
 you should make compat-version 2=2E5=2E [=E2=80=A6]</blockquote></p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Good =
point, done=2E compat-mode 2=2E5=2Ex or lower now defaults to allow-noncook=
ie, unless force-cookie is explicitly set=2E</p></li></ul></li><li style=3D=
"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?ta=
b=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Now also with compat-m=
ode support=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">change 2511</a>=2E To =
unsubscribe, or for help writing mail filters, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope=
 itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"a=
ction" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail"/><meta =
itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"disp=
lay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> =
Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: =
master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaecddaa5e7a16=
e3058f77d8d9417c2caae468168 </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 2511 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steffan@ka=
rger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Wed, 30 Dec 2026 13:23:15 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--HbjAlfS9dLU=--


--===============0038101889966863856==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0038101889966863856==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0038101889966863856==--

