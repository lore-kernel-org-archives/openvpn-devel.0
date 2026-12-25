Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C33606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jRQc5KCb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XNU6QGsw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RWgCfoux;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HVObp4/0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=LZAKIu3xtrm4Ch3k0YwI80j1EqKg9eAjiIPJngWqoOo=; b=jRQc5KCbFqvmRH4W3wB5ou8Zcp
	dPFFo+MYjVBumYE+Y9WbVIaphx21WZZ+kVrIORTrNDfJbPYhoY5WLQnXfQCWmy3RAtyvaybYL/dpK
	mpFyMC2xbu7AeSd1jDxSI1C2QoPYq1/Z4buMeF9ob4/luxvb5A3KMsu88Ub/Q0a24+DQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh5lb-000000003pB-3vDg;
	Fri, 25 Dec 2026 13:55:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh5lT-000000003p0-2HNz
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 13:55:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oR3GbXa/4K7ERU9lxt0/uI8L0uFrgcBsmUIr3PAGPqs=; b=XNU6QGswVdswS085VoD+nLxKBw
 1chBhh7xQ+G8KyGwaHTIIlwys5QWsNkVGQH7u9NKsQyfNXo+EJX0CQyFN/uviWutykIQnhfOFveRg
 17s7kIHHpm8P2YP+BVhWC1kWVVa9YmqN1yZkvw7nL2fqaArybQkFq9xRz1J7M1b5qpHE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=oR3GbXa/4K7ERU9lxt0/uI8L0uFrgcBsmUIr3PAGPqs=; b=RWgCfoux2NgtACrsbSoGnKMFdu
 M37pJ0C+7aIz0SZcLYqEFS0UPiIoTnwYi7VILWRPVOICGwtvsiuaYRBadObptI/C0LXjDsKPjw/vs
 LRJSzJXtIshu1s/ZkGxCp93WyR/5UtV4XRQsU5buUxSusEHfSBlUvCGvBFZqy9jdQcbM=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh5lS-000000001qZ-2zO6 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 13:55:23 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1388531f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 05:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798206916; x=1798811716; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oR3GbXa/4K7ERU9lxt0/uI8L0uFrgcBsmUIr3PAGPqs=;
 b=HVObp4/0z7UX3Hqux7Nyu4CFMKDymGWInM6v8yjEnVpP6vsm2PMVw4uBKh7hFLjed0
 jivWYqHjAvZbOFPIXBfcJvOhc5UEJ/DI5F1aVwVrTnJht7Dun2oqJErhO4XhlXM80zXH
 FZy/IosB0EdWnFgnQXBkgKqxStpRFcYuNtDl/zcpyKR0yspJD7f6639BIKQOvwiJJKwR
 xBzKm8eljXNmHPLqg+zMMBJjV80BwYd1/IgIC7Ro3LtViYoOYRxRyQZZgbe/OzBIHnL9
 KcfkGvJMQMgobjK6Rx9bbNfHBhDIgawx4CUpcD6t1OAAUyJ6wXMCsckPTW/CDg7nFgk9
 yiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798206916; x=1798811716;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oR3GbXa/4K7ERU9lxt0/uI8L0uFrgcBsmUIr3PAGPqs=;
 b=Zw4HgSiY5Pm4GD248mo+bgfCLYNaRdQihpJE2Hvm5ODdJSek/4UEWKdeqRsvVdmGgH
 T8UCtBrTHETWFphIXWB/mng2UHLWKJ2WAwd8AyrP+1YKvbwbbogfYQrBnV2xxdfigNFv
 Iiu59YLmkfwL/R1PA8I1x2qMpFIpHwSVuT4XsztuVFnCwFDuvKejOcRBEoFtisn+BKYH
 IeA7s1+/erRFmxWtdlfGMPmG7SJSXiDBuSIWsVBc9+IORGyKWeok9AbJHYM3pYZwKc9s
 ChQmBqRqI4AfD6Ga0/7DGshSld8BgwNXyPnrV4U/knxQlCV7d8JbM4AXx2QYQydOJpre
 V+Yw==
X-Gm-Message-State: AB4q+uHplUH61MIYl8F43/gm2gvAKQb/YeVLTWUtw99lInzn433cK8SD
 10iYWXemM3XF8ReY0gDjDowang3oiHWTD3vCuV+T7E6jg2e9uluZvhuhkVM2xwRWPgqr4Eiusp7
 vw4ahik9GeUsf4l0bfhLiSO6RLGmPiEDODY0M6tDPgb0jOrmDOWTCIU2yJlyccPAW6/rL2wU/87
 6ANSQnVg==
X-Gm-Gg: AZFdTZeXRGcdVytUa1RGh/oR1D6+uSuQWaGB6sq789W5rZT21hLaVWOnIUZeaF8QTs7
 oxk34h+7ssXLGBggzwnUFDoUk3NBb0fisZAYC8cpAQgcnfpVFCe4HmPUP794fygNvdSpQo0Sjcl
 3x2cgS3krAoEguoCn9kx4e8bDHS/2ZqlO6mYvRfUGiaQTLYdyrnwXhH4hCYYt1y1JTkIqvkFXqO
 ciClWkxQR3nquFYPUcsY/vGgyQ7zERp8Vt+iy0Ochmk1ly1DrcPrEIXHBFfGGZ12QGUsSYmfqtb
 semLACFav8wAnPkluYsB4/rBovgYRfPF9YMkk1JFNMNKa71brO8x0uEnRnng3EfY30BDHy4LjDx
 mbw5l9b5oQ+kIC7ePqrRUMKPo8bC7axHcLArepJROEYQfn0d7VEOqvRTallBN9jQbDGEsUNxHMn
 PMlbvKTneulDWgDY4V5EKqGAK26ZlkPv9FY5RcvLL/jZILHF+3WO3NVoW6YGtODkeoNp1Psst+z
 KxdCPVTgoVq/qTW0Oylqh8mwQbCxI88qlMx8lLB98glT6jYM+X9HHY+/M6EGh2L5k/g6JfTAaVO
 deVxxf8Hpcrc4W/wu50aq+nwDglgt4LROJujvE+SsKBuCFa6C2exrw84FS6ddDjGDs+w6AAi4T8
 F5zDDotf19cKbj7WbtFJ5rOIpjfEsedVEdsKX07z1LiTkAiX0fdi9ccgauBBXy4WE8mDyZ5wnJj
 0FrhFh5IMRXeeCGWl9zJO483oiV+Ri5loALL5HLw==
X-Received: by 2002:a5d:5c8a:0:b0:4f1:4989:6eed with SMTP id
 ffacd0b85a97d-4f14989723emr13006687f8f.4.1798206915944; 
 Fri, 25 Dec 2026 05:55:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f15dfa20e7sm2058309f8f.4.2026.12.25.05.55.15
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:55:15 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 13:55:15 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226
X-Gerrit-Change-Number: 2478
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2478?usp=email>
X-Gerrit-Commit: 85ac1f01b74003cae1ab8b0505cff93329abef1e
References: <gerrit.1798206914000.I13a916207869a84b609909497eb7090517824226@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjA2OTE0MDAwLkkxM2E5MTYyMDc4NjlhODRiNjA5OTA5NDk3ZWI3MDkwNTE3ODI0MjI2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8c13911832b709e01333c9eb7c89b31bd0aad58e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh5lS-000000001qZ-2zO6
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Do not allow
 compress migrate to be pushed
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1899441589669454126=="
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1899441589669454126==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ggL0dBGykCY="; charset=UTF-8

--ggL0dBGykCY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Arne Schwabe has uploaded this change for review=2E ( https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2478?usp=3Demail )


Change subject: Do not allow com=
press migrate to be pushed
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

Do not allow compress migrate to be pushed

This can clear th=
e allow-compression setting which is not intended and
can force a client in=
to decompressing compressed packet  when it should
reject them=2E

Reported=
-By: justwild
GitHub: closes OpenVPN/openvpn#1210
Change-Id: I13a916207869a=
84b609909497eb7090517824226
Signed-off-by: Arne Schwabe <arne@rfc2549=2Eorg=
>
---
M src/openvpn/options=2Ec
1 file changed, 1 insertion(+), 0 deletions=
(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/7=
8/2478/1

diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
in=
dex 68d8062=2E=2Efb71d92 100644
--- a/src/openvpn/options=2Ec
+++ b/src/ope=
nvpn/options=2Ec
@@ -6773,6 +6773,7 @@
         }
         else if (streq(a=
lg, "migrate"))
         {
+            VERIFY_PERMISSION(OPT_P_GENERAL);
 =
            options->comp=2Ealg =3D COMP_ALG_UNDEF;
             options->c=
omp=2Eflags =3D COMP_F_MIGRATE;
         }

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I13a916207869a84b609909497eb7090517824226
Gerrit-=
Change-Number: 2478
Gerrit-PatchSet: 1
Gerrit-Owner: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--ggL0dBGykCY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Arne Schwabe has =
uploaded this change for <strong>review</strong>=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Do not allow compress migrate to be pushed<br><br>This can cle=
ar the allow-compression setting which is not intended and<br>can force a c=
lient into decompressing compressed packet  when it should<br>reject them=
=2E<br><br>Reported-By: justwild<br>GitHub: closes OpenVPN/openvpn#1210<br>=
Change-Id: I13a916207869a84b609909497eb7090517824226<br>Signed-off-by: Arne=
 Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<br>M src/openvpn/options=2Ec<br>=
1 file changed, 1 insertion(+), 0 deletions(-)<br><br></pre><pre class=3D"b=
locks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/78/2478/1</=
pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span=
><br><span>index 68d8062=2E=2Efb71d92 100644</span><br><span>--- a/src/open=
vpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><sp=
an>@@ -6773,6 +6773,7 @@</span><br><span>         }</span><br><span>       =
  else if (streq(alg, &quot;migrate&quot;))</span><br><span>         {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            VERIFY_PERMI=
SSION(OPT_P_GENERAL);</span><br><span>             options-&gt;comp=2Ealg =
=3D COMP_ALG_UNDEF;</span><br><span>             options-&gt;comp=2Eflags =
=3D COMP_F_MIGRATE;</span><br><span>         }</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2478?usp=3Demai=
l">change 2478</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2478?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I13a916207869a84b609909497eb7090517824226 </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2478 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet=
&gt; </div>

</body></html>
--ggL0dBGykCY=--


--===============1899441589669454126==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1899441589669454126==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1899441589669454126==--

