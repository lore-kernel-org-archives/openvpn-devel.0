Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CEE606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 14:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TJlUMRf6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ArJ98Ew9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FZXrpjOZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=V8cQRkgm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=bAzYEZidc6uiFNN1YHutN+CR8dUEbTlX0/40HT8OgHs=; b=TJlUMRf6DuQE/oV+MEjfG8Czon
	q5Xk16zMdPhmjnl6wvr6UiNSKOzLY8eSR+smSi+fny3r29xA4t5p6RpGay+BJKvJ04Ze/E0ryIXer
	whMqL6K18JY2EIPv2WoqmmszecAkHoz+MqU6wQMOnyipk0qZiUnUjVix7hGcXGm6F3Oc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXgB5-000000008JT-1Xfg;
	Sun, 29 Nov 2026 14:46:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXgB4-000000008JL-0MMr
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:46:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oIJx7NxUVDykYMeLDaAks8/2gHXM8DCd9oJPvQfdsU0=; b=ArJ98Ew9d4PWXZhk6H1isFIOqk
 vWxdD9DXNMWHPc2av9+fz+3mo6hn0SC721zum9mStKEfhtqAUygh3y9TbXNbe4Z9nML14Qdhrk0Xs
 2vYegYg6AW6ZZguXi0s+oobl2FkKi6t49IFBydDZtWwR42LBidVx0AOrzcU45nHKi3Lw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oIJx7NxUVDykYMeLDaAks8/2gHXM8DCd9oJPvQfdsU0=; b=FZXrpjOZQ/miBlhGsUBAnXOjmL
 IkGBMywtfVyeP87fPXlq9FweugB8sJvCB04UmDNunVSDone/rLLUSzDbJdsuh5eIjhngzs6Cgh22a
 hOUQ5L1fwQxp7xsB/6nXXa8bbPXS1lulI1nftlktWOJE93H3VYdEvVumKCHRdb44OEww=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXgB3-000000001Kn-03Fl for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 14:46:54 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-49465892f7bso7046106f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 06:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795963606; x=1796568406; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oIJx7NxUVDykYMeLDaAks8/2gHXM8DCd9oJPvQfdsU0=;
 b=V8cQRkgmdqDjK3ZxjoRRjb58GKTutbn4X9I+MIzZ3N5rRFq3Aqwcty2cDa/ZCU9vGe
 srFG2UVaFEPUmhbRE0nMq1BY8iWfOF9iaGpVRXZ2/4iFRkqOhqcFuhgqmA62G3GO5gQ2
 jRP+C4NNRwxZSI+v9wlnIBdhmI76tk8jfwDybxVsaipS1aAfHb7FJ29MBusMUngrnywa
 CKrHuONtkhiCAm1P+AKc7lkvx+TGt1P9FshLdEPdyJPvyRpLCB6rd+DpaTSfQOwJwAUd
 jdWYbA/q7YE+OuGJVicDZRzTO3EQrtLTVdHb25/ovQS08VIp1kmdRuPRd5CC+eSmU0Su
 bQNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795963606; x=1796568406;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oIJx7NxUVDykYMeLDaAks8/2gHXM8DCd9oJPvQfdsU0=;
 b=BO0Pf6eOx389wkNCMy/pNZ+LIyYur72wkM/CilI4rJ3Sz7xMAV6r0R8vB2JyAGd8vk
 yvZu3InxoWzBsiRBeo+iTnPS13tXVcR9krrGU9EeUBvlENKPiV8vkhu1vmbyST1i13BK
 DtXdX9pOG4VMxbnOLMDJL3RQYlL0YaGOCVWOMb9MS0+bB/JdP22xir3Us7UKXH7TnzId
 ROzbUQRTbuTIM7sg1rkSpDyM4NUlMd68ogHXW/QWgOoIvk2LmEd2gVtJ5w9KXR7h6SsR
 z3/9XzSgMLkcEThbznKPteOmeKtQ8cn/q7dHscNRSn0DGURsVhUlfO5smVjC+4h6AJZJ
 rsYw==
X-Gm-Message-State: APuU4Z+oJs897vFcP67ptYHGt4stxaZLSHPGZhm2hM3L3Slxr3VmvKWo
 R+XjLL3L3rvUzWS+8dwXCcgwuAUy8+v+RkHEil127igJYi3YT5w+uJwvWZvXrrgjN0FQr1eStpq
 gPYDKukF1xpgXcRSck06G/pQY+INN0ESYJW6toPpoBOvhkvEHFJNaDHuUODjJ/wlRfQCl
X-Gm-Gg: AZFdTZekfARED/vvwgMisHS4gDCahlKxRVx7CEDC5RNNzPE11mbYaIW7uB2iOxnrNYf
 sNSRLJPU6I55Y89NizsWhbwz2J+tzm2tfOrGrKV4AtbLQlaSqBw3RdhZ84hLFLZI+2N/gWjPtgf
 +pCT51+yuqQxE/IqeNSsl7YOnz6UUCo+03ZfZJjPl+CwcNVZ4gHzqBNQydVraYFXbj0BA2MPNNl
 UiJ/uFqJyshhSBB44U/f9Rvq+1VyBJaZLF1AH0jEH4OJTp/KbBtMAegaFCBB2ey/k2Q4XswRp91
 EDctpduYu1dZKNKaYCE9+x6nuNXwyQfrQ9WqQxhyYQtKaoUV3agdsatS4etW7Cfrr2xCKqQr1fY
 D3kJ5QdxgM35to7ukSNWvPm4MLkBnaPM+i2Q+sJzZO6z6PEDKy8DiMFkOb5K8A+BseeDKbkFiZQ
 xdlay7Wn0+H8cEBXZOLYOOwTlfQjDvFtzFbqbloHQDfJOC/BkvJzIVYx75D5szAQdOKh6Fdi6KH
 QAsuudoUKWOis6ZXjQvQPsptecj0AFSm9+Qz5OpIr0x7R2LZNR0BNJ4dLN1zl/gb5QiUtiXmPQr
 hi34AhjFTTbqCfF2jBzxYtofmOveOc0PMe09IO3ILe3yRQDt/p+jjHd2XJRGuJ0q+G86sUzJodp
 nircdRdKDMPOlzhNAscyiRRAYyl2eX23zXDYudsAmn5RJet5c4tGrprogiugnxeOP0FCesVYfCO
 2TgvVHAgCKxU1iQzY=
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id
 ffacd0b85a97d-4abaac57bb5mr56124070f8f.6.1795963606289; 
 Sun, 29 Nov 2026 06:46:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b1ebsm59581090f8f.33.2026.11.29.06.46.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 06:46:46 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 14:46:45 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
X-Gerrit-Change-Number: 2368
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2368?usp=email>
X-Gerrit-Commit: 1aca1e0f8da0bbbd68b522562a68176309e3afba
References: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYzNjA0MDAwLkliODhjZWM2ZWI2NzljYTU2YTdmNzJmYmVmZWJmZjA2M2VhZjdjODNiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a1b0f9de57f32a88fb19d1c673f7c8187e138b4f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXgB3-000000001Kn-03Fl
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: CMake: drop the
 no-op --wrap=parse_line for test_networking
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5078039131107784578=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5078039131107784578==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lcT5BoR23HQ="; charset=UTF-8

--lcT5BoR23HQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2368?usp=3Demail

to review the following change=2E
=


Change subject: CMake: drop the no-op --wrap=3Dparse_line for test_networ=
king
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

CMake: =
drop the no-op --wrap=3Dparse_line for test_networking

test_networking def=
ines no __wrap_parse_line() and none of its sources
call parse_line()=2E Th=
e autotools networking_testdriver never had the
flag=2E

Change-Id: Ib88cec=
6eb679ca56a7f72fbefebff063eaf7c83b
Signed-off-by: Razvan Cojocaru <razvanc@=
mailbox=2Eorg>
---
M CMakeLists=2Etxt
1 file changed, 0 insertions(+), 1 de=
letion(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/68/2368/1

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index c6dc=
f65=2E=2E76d0dd8 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -9=
79,7 +979,6 @@
         )
 
     if (TARGET test_networking)
-        targe=
t_link_options(test_networking PRIVATE -Wl,--wrap=3Dparse_line)
         ta=
rget_compile_options(test_networking PRIVATE -UNDEBUG)
         target_link=
_libraries(test_networking PUBLIC ${RESOLV_LIBRARIES})
         target_sour=
ces(test_networking PRIVATE

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2368?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
Gerrit-Change-Number: =
2368
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--lcT5BoR23HQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">CMake: drop the no-op --wrap=3Dparse_line for test_netw=
orking<br><br>test_networking defines no __wrap_parse_line() and none of it=
s sources<br>call parse_line()=2E The autotools networking_testdriver never=
 had the<br>flag=2E<br><br>Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7=
c83b<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---=
<br>M CMakeLists=2Etxt<br>1 file changed, 0 insertions(+), 1 deletion(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/68/2368/1</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=
=2Etxt</span><br><span>index c6dcf65=2E=2E76d0dd8 100644</span><br><span>--=
- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span=
>@@ -979,7 +979,6 @@</span><br><span>         )</span><br><span> </span><br=
><span>     if (TARGET test_networking)</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        target_link_options(test_networking PRIVATE -Wl,-=
-wrap=3Dparse_line)</span><br><span>         target_compile_options(test_ne=
tworking PRIVATE -UNDEBUG)</span><br><span>         target_link_libraries(t=
est_networking PUBLIC ${RESOLV_LIBRARIES})</span><br><span>         target_=
sources(test_networking PRIVATE</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Demail">change 236=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2368 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--lcT5BoR23HQ=--


--===============5078039131107784578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5078039131107784578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5078039131107784578==--

