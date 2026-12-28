Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A143E606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 18:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iGMOJh/+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GX14lJ2N;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YE57HPw0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=O1GKUdjR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=STZ/B6LRJ7NM/xR5nPEbJFMekbmzmIJ1KN5bckwjMzY=; b=iGMOJh/+V92Va9dawM2+eWT/hQ
	eG/UBWOw/DTa1jpjOFjEpLwZkuNOpVNsWlZj6b083Hv55kR+sMQ1S53G3mql1xDj/WqZS5K5xdVvT
	7df1pkuDCfJi9HA4IZ/tZ3bsUMfjschXOuru7Ewvg/9L69RAmVOPP4QXTMcEasTcGqhs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiFCJ-000000001g6-05dS;
	Mon, 28 Dec 2026 18:11:51 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiFCH-000000001fx-1TxK
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 18:11:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dFi3g1SAWXHNzbqiCpyNeg5JRiJtLNFuX3JpQ0m0OaY=; b=GX14lJ2NLCKWmqPer85QAj73k8
 qAjKewnBwrGzlOQluT31HVH02iwKyqy91PWEq+Wb0E2+sxrku6hjPqEV5AVcf5eCnN1del/NxA6Gr
 Qn8/qCuHw7PE0tqMbg8O12CjH6jwczw0hRtkUXylfZZjVvn2hQPU/1U8lxfeJM8QWNsY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dFi3g1SAWXHNzbqiCpyNeg5JRiJtLNFuX3JpQ0m0OaY=; b=YE57HPw0s0KV7vA06kh/GNQx3Z
 Zj/YDPa/iYdITecm/7duuEsRrXtfcHu6V8sHrpqGnyZxjgA5Y4AlBDWv8th9CFuNGnpKrg68hV8Cd
 j0V4f0PIB1JhbYTdlvXVoIjay9m80cM68Bx94mR5GtE3p/acTstrWEQqbDGgVv9ggQ48=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiFCF-000000008Gy-2gqa for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 18:11:48 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso52088685e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 10:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798481501; x=1799086301; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dFi3g1SAWXHNzbqiCpyNeg5JRiJtLNFuX3JpQ0m0OaY=;
 b=O1GKUdjRVJyvl7OA3iW5qYo+bs4xlYZIp03+bNyxO4Tdh8Z9Foi4n/xDCzoGup5DId
 yJoo+XCIN5+J/+kyINig0MJ+c5rLrNJ6wmJYgNKey9CuNjNWRJnWhBIjpDbCRYNBa85O
 K7dMVv16iOPZillsIto4yFMqt2bDyJU36Dj5ieAe2ye4zzP0xrHuBF7DtjD0tVQPqdrs
 gaLd6x2G/oopxqS37TlaPBi920ROnNejSdqme/LybwzVQV3pMnnHSkNOfiDX1wotONsv
 rz3YqxW7rpRcYUdKc8jbaEYJG7Ru+B1ebpHBL4ZJ9fwxtmVjIPsXkZ5oQ/q40AuEd76x
 MGtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798481501; x=1799086301;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dFi3g1SAWXHNzbqiCpyNeg5JRiJtLNFuX3JpQ0m0OaY=;
 b=y34RDq5pTa2IOcKOKvoJr+m7ek9chGJvVSWQ/MCjSk3rJy0LigSH9nTM45CgK8HFeZ
 JOfVEpzq81xOvbTN1tgoufMbbAX9DrzF7qBY5W01hcBu54BH3sx/ukOxQRi26SqKrgP9
 e1SAlG02HCrIjKev/yLwgxVYiv2Qvjiq6YZexg331zd9q4yPR7wSPXUiUCZGQDubQFNv
 zc9KBNG6aCgN09eGB3hP73zuJ7GI9Ccl0s13yt6LmqHtrITbNAyjjgJwkSaDuhTmFD5X
 vcPMV9/hdTaMeZuXMcWBvfyxF0CMQ/1ocpoMlvXm7fod2BwMlqsXBvuxSjyaoqcF2SZE
 p36Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGabgqS9+mBFABWZTHII7oWyDtteu94rdugUaDPl1Nk4HSKWnf6QoeLCHCjXZjdMGblsK/7zg3HgVTObMha@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHWnwtQlhv9OUPVy1QNRud/1tn4Qm0Jt1QluPP35u9+4xkrPDT+
 cP2P8AKN5yzbShW/FEqYWbM6roSFhSX5rS9zAVwTbu6Nk66YasACP8LnyLYOxkFKsL1O1eS3Iyw
 JcFtSVvefVA/NA9RKDN3yd2enh0o4CtLvLX9wBkRasOZ0rteaE9rW4dG9s6R41u00TA5F
X-Gm-Gg: AZFdTZd01PJFSjq9xmtbXj7Y4ShWcijoGEUV7v8i8aLpb5Uu6YSBqKmwVRC6EqIDt+j
 c8jc7LeOs+FlnCeHWCFWbXdEpQfIzPoT83C9piIpDZrc5Pq2G4/HVJByD+1t+neVgHVDQV7zld9
 oXT4dpCWlKSe8KNg7IQw8Me2uX4k/qj4TD3bbGdzXFL756E38Lw/dzTLMPGUHL/EdCx1iqCKq8N
 Nb/K15vz4NUGR+UXbCf8wrSVzki1I+N1F1o2gXGpNEpzCHAHkIJKEE2go/BIn5dZSQbr/HRDOQ2
 GjP57kZyS3V+HvhwXWEi+p+6y+rkWTB0Ic/nuFyIsePnfxEgVuJisusBb4kr0vaSKHATTDqm22x
 nShER1TUJeZolWsECLLz1LrF44nq59HUxrHjaf6osYhHUi5vDz0KadkLEQaw/3HTaZuIPAcYo94
 Z71WevQrH/kcuViUhBB1dWNYbXkjHBE6SXGMU4GkfJiEcfJfZrl3V4xFjbYecVCS8NzRV7Y+2v1
 2EYAD1v8uNt3Fscnv4F3/ymBARDEE1SegP5JfmcYaJnXTTRw5tN42XW2mxIRsNzgPIBkU3lz5fG
 mozfi/sMkfb3nWUXqWieNKVBqkpC9bkeLJ9kF1A7Hr2g7Q1nA1M/9ptirokwm5Cwwc0pw7XyBzv
 GCdjuG9X3wrIsi0eSiNTHHMDMxIFX9hmHWxSawODk9HIEDQiSx1qBrIEwDAh6O+e3QIlRzJ9XLE
 FUX1CC/cdE0+GTb0aQafftCEsFNZIkoyyi1bI9vbA=
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id
 5b1f17b1804b1-4bdcf85ebc3mr335525455e9.4.1798481500976; 
 Mon, 28 Dec 2026 10:11:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdd83888d2sm385929445e9.4.2026.12.28.10.11.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 10:11:40 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 18:11:40 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: 2575ba2c3329780f774f280871f60664af8e3a24
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d049178b42041ce349d4eccd6fa624d9d4fcca00-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiFCF-000000008Gy-2gqa
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with 'remote SKIP n'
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 camilomendoza.dev@outlook.com, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8068794122871597587=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8068794122871597587==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CR7vLaHmdN0="; charset=UTF-8

--CR7vLaHmdN0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2493?usp=3Demail )

Change subject: init: do not overflow the r=
emote index with 'remote SKIP n'
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

init: do not overflow the remote index with 'remote SKI=
P n'

With four remotes, "remote SKIP 2" and then "remote SKIP 2147483647" =
on
the management interface crash the client: the count is added to the
ind=
ex of the current remote, the sum overflows, and the connection list
is rea=
d outside of its bounds=2E The documentation gives no upper limit
for the c=
ount=2E

Do the sum in 64 bits=2E A large count still wraps around the list=
, and
smaller counts behave as before=2E

Tested with four remotes and Addr=
essSanitizer=2E "make check" gives the
same results with and without the ch=
ange=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: Iaa4d83de0a18a=
871c188fd717ddb8825f8fdd119
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava =
<camilomendoza=2Edev@outlook=2Ecom>
Acked-by: Selva Nair <selva=2Enair@gmai=
l=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493
Messag=
e-Id: <20261227154943=2E30873-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261227154943=2E30873-1-gert@greenie=2Emuc=
=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openv=
pn/init=2Ec
1 file changed, 4 insertions(+), 3 deletions(-)




diff --git =
a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index a393ccb=2E=2E44137ec 10=
0644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -566,16 +566,=
17 @@
                  */
 
                 c->options=2Eunsuccessful_att=
empts +=3D advance_count;
-                l->current +=3D advance_count;
 =

-                if (l->current >=3D l->len)
+                /* 64 bits, =
because the count can be as large as INT_MAX */
+                int64_t ne=
xt =3D (int64_t)l->current + advance_count;
+                if (next >=3D =
l->len)
                 {
-                    l->current %=3D l->len;
   =
                  if (++n_cycles >=3D 2)
                     {
           =
              msg(M_FATAL, "No usable connection profiles are present");
  =
                   }
                 }
+                l->current =3D (in=
t)(next % l->len);
             }
         }
 

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit=
-Change-Number: 2493
Gerrit-PatchSet: 4
Gerrit-Owner: Camilo Andr=C3=A9s Me=
ndoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gm=
ail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>

--CR7vLaHmdN0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2493?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">init: do not overflow the remote i=
ndex with &#39;remote SKIP n&#39;<br><br>With four remotes, &quot;remote SK=
IP 2&quot; and then &quot;remote SKIP 2147483647&quot; on<br>the management=
 interface crash the client: the count is added to the<br>index of the curr=
ent remote, the sum overflows, and the connection list<br>is read outside o=
f its bounds=2E The documentation gives no upper limit<br>for the count=2E<=
br><br>Do the sum in 64 bits=2E A large count still wraps around the list, =
and<br>smaller counts behave as before=2E<br><br>Tested with four remotes a=
nd AddressSanitizer=2E &quot;make check&quot; gives the<br>same results wit=
h and without the change=2E<br><br>Assisted-by: Claude Code:claude-opus-5-6=
<br>Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119<br>Signed-off-by: =
Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt;<b=
r>Acked-by: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt;<br>Gerrit URL: http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493<br>Message-Id: &lt;202612271549=
43=2E30873-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eor=
g/openvpn-devel/20261227154943=2E30873-1-gert@greenie=2Emuc=2Ede<br>Signed-=
off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvp=
n/init=2Ec<br>1 file changed, 4 insertions(+), 3 deletions(-)<br><br></pre>=

<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec</span><br><spa=
n>index a393ccb=2E=2E44137ec 100644</span><br><span>--- a/src/openvpn/init=
=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><span>@@ -566,16 =
+566,17 @@</span><br><span>                  */</span><br><span> </span><br=
><span>                 c-&gt;options=2Eunsuccessful_attempts +=3D advance_=
count;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
 l-&gt;current +=3D advance_count;</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                if (l-&gt;current &gt;=3D l=
-&gt;len)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      /* 64 bits, because the count can be as large as INT_MAX */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                int64_t next =
=3D (int64_t)l-&gt;current + advance_count;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                if (next &gt;=3D l-&gt;len)</span><=
br><span>                 {</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                    l-&gt;current %=3D l-&gt;len;</span><br><span>   =
                  if (++n_cycles &gt;=3D 2)</span><br><span>               =
      {</span><br><span>                         msg(M_FATAL, &quot;No usab=
le connection profiles are present&quot;);</span><br><span>                =
     }</span><br><span>                 }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                l-&gt;current =3D (int)(next % l-&gt;=
len);</span><br><span>             }</span><br><span>         }</span><br><=
/pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2493?usp=3Demail">change 2493</a>=2E To unsubscribe, or for help writing =
mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<=
div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119 </di=
v>
<div style=3D"display:none"> Gerrit-Change-Number: 2493 </div>
<div styl=
e=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> =
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlo=
ok=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>

</body></html>
--CR7vLaHmdN0=--


--===============8068794122871597587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8068794122871597587==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8068794122871597587==--

