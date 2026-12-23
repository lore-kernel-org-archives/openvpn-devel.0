Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C04606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VwsfSgrJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EecR/Kzb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=emDrBXHC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fEZ194Zs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4hTFDwRfT/I5AJHalllyblYPbOW4mEqjpaQugIYRosU=; b=VwsfSgrJDxocHDLSEWyQWaNpx2
	NEXaDlHM/IyauoyqKG4HbC99PObtfP5EMvk2KGwDToT/OiN9XFFzs/bpc41kuvrxIr+z9VFOP7i61
	Bbq5KNGad6GlPCqoWKeqmbifiaSPfUl5gCy9btQUiQgbv7Q4ogydlwyL44Ckk+s8pFnM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgKuI-000000003PO-1Vfa;
	Wed, 23 Dec 2026 11:53:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgKuF-000000003P4-1vFP
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:53:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GT+l3WPZJdwNM7Cm0PhTTNNNbB806oMnvgqHbD1hqZk=; b=EecR/KzbcLIrkX6uMhvreTr486
 /Hkp1O6i3jSQaAZHq07TcUACLsD1DpxyfsnTFVdQ5xMl5QvVbyB4IwAz7hgXn30yzVtg0pJXR1MDQ
 sBG0fCuHlzdIOB+qaD8eocwlEdEsyutFzJhNKHBNajh2dDucdtQzW9vGUr4Fyzek1jqw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GT+l3WPZJdwNM7Cm0PhTTNNNbB806oMnvgqHbD1hqZk=; b=emDrBXHC5flITnKNQeB82pzZmF
 2ZAbtIM/cJRQfJzlmq8JFlN4U5aYCQUWQ3lBOOu2gFwQylpJsK7NrFA0K3vvsda0TdZUHbi+1eqAZ
 3aPeCuDXMBn8qTQ3bUas5olbegGp/ez6N34zmQOQE9kfzxakkwbB4nN/REa/P98SfYK0=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgKuD-000000004jB-3H2G for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 11:53:19 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so12981225e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 03:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798026791; x=1798631591; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GT+l3WPZJdwNM7Cm0PhTTNNNbB806oMnvgqHbD1hqZk=;
 b=fEZ194Zsmn6fK+BrxXd38BkH0s2lDmbuFMJaXWpdeZ6K42Kny+kpK/OhTLE7NNbYZK
 jlAQY9olErtOt+qzH0ClGG2OuueIcD2XL9fJ971OFhCza7llUHbhULnwIhvWddgEgVfP
 FLFlk2jzMwcaTV6DNXK6/y9NYHXO/bhoCwadYIpiw8qHz8ybMidmLDTg+Z4EhAwI13Fx
 1w7Rfmw3Fd1V6PubL4rAUGf/B/UwfETtm3XN8GyXhwIoM2T4dSTJFizKoQCJE/feBw7D
 EtFaNGybC4Ser/7mCU6tfcS1LSQghkPQBpnokAe8ks9ezsdkZIybJ8fwC/RZZnBIKxNC
 83UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026791; x=1798631591;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GT+l3WPZJdwNM7Cm0PhTTNNNbB806oMnvgqHbD1hqZk=;
 b=EKewz0NCCojRp+ZvX4OYs2U6BGgR8KgZJY0oosOdz1uHSrOE8J/ZJHBZ+T2szvTW17
 Telc3yT3zaYnk52KlEbltEMVQKD3zEnVz7M/ZOji1lfimi3MAKd71pPFsDAzmhibWc4f
 QYo/IfGmtrqWjRXNdLP83zEOeYj3MKUtQhOcn35fMBzj4hTyy6gm+FvPkaupO+PnhteP
 lW986B9Tsu5muulJJ4WXc7+8DgRQKsG/6lJgUYzaWOyyybOr/3x+8BhZr6Tfzhs5Zn1R
 A1kEHeZGCtkFpNua9JwyH64w9FqF2HQoEwC+Ho4J1qnYo+5JboJvLixzm6gnL8yBxVqL
 nc4g==
X-Gm-Message-State: AB4q+uEK+rBVMPfD+A6I2O0N/8mZco8We49lZL+0kitazVRpQOkArRp7
 wIMxb1Q8Os+fsDGV7mUJXl0EgHGCTt7I9zMUB0AjbkScD35z/TqU7JlJ7x0TYRw+vvHxbDbVZFI
 /Og5EUZwiHIeSUu8SY0HImE63ahr02ZVnHVS7vxHHdsXtHmQ64N/YelZRKX7js6aIHge0
X-Gm-Gg: AZFdTZcbsHkaId+Yg6Cc/Cl5bVg0rqXkP2/gwPpOSb2QOLBgzwyvDUSe/OXPYLhX1et
 uqmrCMAj5hQKLce4RB8rn0MEQD8ikquA1gF2o4TzAcWvsBnk1AnRcloQrys8pV5Zchv13Lis7XW
 AEOkMsfCXbGCsX/riyJEDwvXw0WFAfouOq96Ku2/VJ9/XP9KqRBpbSBfWbi1iSkaeprw5lSDfgK
 9N1diFfnTlpP5JQ+AlRTfQZWuTYNJa/ip3Zrza/ZOAAhdCDIyq1DDuvwhn2rvvn2axWqcSilRte
 xjArKJENkAb0j0k0tV1SlA0/CuWL/F/ynMjDaKLpHw3VLRSpKqjbW7jvFa8pu1dAgJbe28Dvq/a
 DyFCKiDtuAq9nraBSF1bQYKLYRqWEvIBVA+jgm6KB9trWtc9hA4KbDFSiJr0nANeflhiaXQjmx8
 VQSP8rzl4pXlpwSDO5gM4hIpiTReq3f6+amfqXmTBSWgZvE6wvQNaoduSVfj6zy73ooscDZ0f6d
 P//4jZsjuqczsoGhMj/8MlV/4n1xdwYNricjAen5NNYxKXuX5S1OkDlZiZnlEIghkuVWfVF+xax
 nnS99z4jnXPXhNqfe5TC9thEjpkC7WeNbRFPQGe+M04cDBIaNQ/vv/uZownGdeNlzo2KwfqAUon
 IdzE5Q54Dii7+CEWd1ToaheKl0xXAHMNXkEzzeayWwhM9Dmd+NYNzWPzlVw/vB4RKr5C/K82+Jl
 EdetZyBZUR8RObjRjW3JUiuHiQSpsqhVo+x5FlRA==
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id
 5b1f17b1804b1-4bdcf8ba15amr94502795e9.6.1798026791029; 
 Wed, 23 Dec 2026 03:53:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm172287495e9.1.2026.12.23.03.53.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:53:10 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 11:53:09 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93
X-Gerrit-Change-Number: 2456
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2456?usp=email>
X-Gerrit-Commit: fc6fbcb0f6cdd4e3f50d0a2f1d563378e0f30f22
In-Reply-To: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
References: <gerrit.1797861053000.Ia5c656b8a7dd103252474061be0244483fad8e93@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODYxMDUzMDAwLklhNWM2NTZiOGE3ZGQxMDMyNTI0NzQwNjFiZTAyNDQ0ODNmYWQ4ZTkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <142c7c301967bbcbdb4b983a21be38667c3da5a4-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgKuD-000000004jB-3H2G
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socks: Fix
 sign-conversion warning in recv_socks_reply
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
Content-Type: multipart/mixed; boundary="===============3891191239769206120=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3891191239769206120==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cmxXluAW1qo="; charset=UTF-8

--cmxXluAW1qo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
456?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: socks: Fix sign-conv=
ersion warning in recv_socks_reply
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

socks: Fix sign-conversion warning in recv_socks_rep=
ly

Make the buffer the same type as the content we
put in=2E

Change-Id: I=
a5c656b8a7dd103252474061be0244483fad8e93
Signed-off-by: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456
Message-Id: <20=
261222220552=2E26146-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=
=2Eorg/openvpn-devel/20261222220552=2E26146-1-gert@greenie=2Emuc=2Ede
Signe=
d-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/socks=2E=
c
1 file changed, 1 insertion(+), 10 deletions(-)


  git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/56/2456/4

diff --git a/src/ope=
nvpn/socks=2Ec b/src/openvpn/socks=2Ec
index 51e3a1e=2E=2E36d397c 100644
--=
- a/src/openvpn/socks=2Ec
+++ b/src/openvpn/socks=2Ec
@@ -226,11 +226,6 @@
=
     return true;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragm=
a GCC diagnostic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-=
#endif
-
 static bool
 recv_socks_reply(socket_descriptor_t sd, struct open=
vpn_sockaddr *addr,
                  const struct event_timeout *server_po=
ll_timeout, volatile int *signal_received)
@@ -238,7 +233,7 @@
     uint8_t=
 atyp =3D 0;
     int alen =3D 0;
     int len =3D 0;
-    char buf[270]; /=
* 4 + alen(max 256) + 2 */
+    uint8_t buf[270]; /* 4 + alen(max 256) + 2 =
*/
 
     if (addr !=3D NULL)
     {
@@ -315,10 +310,6 @@
     return true;=

 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic =
pop
-#endif
-
 static int
 port_from_servname(const char *servname)
 {

-- =

To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2456?usp=3Demail=

To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eo=
penvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia5c656b8a7dd103252=
474061be0244483fad8e93
Gerrit-Change-Number: 2456
Gerrit-PatchSet: 4
Gerrit=
-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>

--cmxXluAW1qo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2456?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">socks: Fix sign-conversion warning in recv_socks_reply<br><br>Make the =
buffer the same type as the content we<br>put in=2E<br><br>Change-Id: Ia5c6=
56b8a7dd103252474061be0244483fad8e93<br>Signed-off-by: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/245=
6<br>Message-Id: &lt;20261222220552=2E26146-1-gert@greenie=2Emuc=2Ede&gt;<b=
r>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261222220552=2E26146-1-g=
ert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emu=
c=2Ede&gt;<br>---<br>M src/openvpn/socks=2Ec<br>1 file changed, 1 insertion=
(+), 10 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/56/2456/4</pre><pre style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/op=
envpn/socks=2Ec b/src/openvpn/socks=2Ec</span><br><span>index 51e3a1e=2E=2E=
36d397c 100644</span><br><span>--- a/src/openvpn/socks=2Ec</span><br><span>=
+++ b/src/openvpn/socks=2Ec</span><br><span>@@ -226,11 +226,6 @@</span><br>=
<span>     return true;</span><br><span> }</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__c=
lang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC di=
agnostic push</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma =
GCC diagnostic ignored &quot;-Wsign-conversion&quot;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-</span><br><span> static bool</span><br><span> recv_socks_=
reply(socket_descriptor_t sd, struct openvpn_sockaddr *addr,</span><br><spa=
n>                  const struct event_timeout *server_poll_timeout, volati=
le int *signal_received)</span><br><span>@@ -238,7 +233,7 @@</span><br><spa=
n>     uint8_t atyp =3D 0;</span><br><span>     int alen =3D 0;</span><br><=
span>     int len =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    char buf[270]; /* 4 + alen(max 256) + 2 */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    uint8_t buf[270]; /* 4 + alen(max 256) + =
2 */</span><br><span> </span><br><span>     if (addr !=3D NULL)</span><br><=
span>     {</span><br><span>@@ -315,10 +310,6 @@</span><br><span>     retur=
n true;</span><br><span> }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic pop</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-</span><br><span> static int</span><br><=
span> port_from_servname(const char *servname)</span><br><span> {</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2456?usp=3Demail">change 2456</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2456?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ia5c656b8a7dd103252474061be0244483fad8e93=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2456 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--cmxXluAW1qo=--


--===============3891191239769206120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3891191239769206120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3891191239769206120==--

