Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E49C606A335
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=J48+xH7u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=F27EX7OA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c1TA2sK1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cSlH+lYb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=qHeJumvgYk9odeKML6BT86rQWDlHGIjZAODCARRuMYg=; b=J48+xH7uDEZ9PPoE7bqHd5pQPa
	vNKOl0WVPWJPda/YlODix0wOe1oGJsgzcz0ZEptmqGaHtoD8LxQK+Xto+sTi3hzxrDkugiaI20prC
	Cuuq+ABDsEsZmPgYSByGtpq8zR+JjWwF/St5G0uF76kcwtIQqrf28wfEbE4HxWFKRKYE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY0bN-0000000030h-2Hne;
	Mon, 30 Nov 2026 12:35:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY0bD-000000002zp-1ggy
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 12:35:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FDcoEo4xRgv0uV6eJs4XA4qEesqz1cKa8xe2nQ22ez8=; b=F27EX7OA1iyL4Kxa9Q1Gl90q0c
 T7TIDKCD9EKp0bGIl6Cj7/HkTIDdvXHLDfDevlDJOi+/d78qRuKH/1Z6Et7jSuc4RPvhgLNBb9Uxj
 MoeZNuW+d03YMoT96zf9nfj+Zp83Cd2l8SC/pF3l7p2GfOb1Hl08tg6h1u8aMagw1xMU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FDcoEo4xRgv0uV6eJs4XA4qEesqz1cKa8xe2nQ22ez8=; b=c1TA2sK1JdRwOm+upiv/15Nyjd
 z1+lXhQ0gJe5p6Suw/8KFLv+6jDjta3cICG67DD8FqW2W75PEBwMh2NFQoZgFp7igHut+BfPyKmFh
 G+Rjy+1gpL5dsZt3LcKZg9AYg1oXCyXxek0ZI0+pJdRss+UgFnA6w/WUdToLwHW9l6IY=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY0bA-000000005M5-1zDR for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 12:35:15 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so106672265e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 04:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796042106; x=1796646906; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FDcoEo4xRgv0uV6eJs4XA4qEesqz1cKa8xe2nQ22ez8=;
 b=cSlH+lYb2HwnaDizveoj/L13Qq65q1aaKndNUwnqyfDVqI5DRx2hO0mbbIsiN38zon
 vezO4c16MWizkQHwOOXpkG49Jcn1ZYTBmppCBGx+Xa46xe2cE7UfckQQGcjCGFcEcoDH
 0fh/wRKS/bDitMug19kg6aN+CBTHtMIdWrGYkf2n9Qi/OGRsH7rL9pDUb2HKtW864UL4
 xhiMAP5NgpdWgC9jESPOsMyOHV4LQwCcY0DtlIxiEQiQtU6tTz37DHjM2Y85u7KoRs1g
 Ojm8L+m7c9qAofIN+WAYKRs/eRZsy9AYsGtuZdIAuGTEk0nxigGD3SuH9BpU0Mn8+SY3
 ukAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796042106; x=1796646906;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FDcoEo4xRgv0uV6eJs4XA4qEesqz1cKa8xe2nQ22ez8=;
 b=W0G2HtyKfXt7Q2hAzh5Jn3l87mLve2cTbx/z4nJwb3emehtSxKvEbW/VBKZ10H7H4q
 gNJivKmZeg59xEYdGmyx6mcGbkRyagjfF74Z2HjoMlV3hMMUzYPT1c7uz/D/Vszm+k2p
 OiMDLYucE7X4XLJDSWdTCrHiXMWUO1pKK7k7hOcA7vQqfxnjlEn7zUcg9/S0jzhIda64
 /KDKmwU4PZZ7p6w6bR2GFNKKRVYi0X2bGLIW18Iun61rIQWMPnuRu/wW52Ye4sSc5D+g
 kL8EEWspqqlQaQc/Czy99FIf14Lf+aKlSWxgBBexG9nBCIRzrwPSx5x0YEx4sdfhgbVA
 VBlA==
X-Gm-Message-State: APuU4Z/e3JLqSnnPoEL+iueE6zqxhc5dfdr2sT5dRmmHPe11yihj+KdQ
 s7+0H5jdqGxp/XT/whWSsBFFm0GIsnBi1yQpnD6FmI6yr/sMGHqWWq7sk1vqBz+0D851KBdn8hm
 iYpzcLnmAh6Qo7ash19QlobcSFNkqhGJzYcNduxMVX9KpEm1W0KazMIozPpLdnmxUZBugUtZJoW
 fhfFYC7Q==
X-Gm-Gg: AZFdTZd9tRtV7byikhf20kccua8ZJ5X44b0qKatTiTbzEp86SxxuCVPGv74POrRqM6n
 71NfES4w/nd4hJIQQK9pUbh5ZPo2e3adxyM2O3MCowErXqM6toc5yAbdxvntJf4cWxewFzv27fW
 SQswJOeHxhzKL5UPr34PuV9x2n8OoUfRz9q+CbBxOrSKn8k1XlpD4IeGtWvq0gKhRJd9o7TBZeH
 5oan41U6S+4sA844Rk/PvJT4mP4GIDOr1b+253lwL+0lSe1z/KTkLW5iyb/sEpkH7du/sZwRxbT
 a+lCRY0KBcnUkciMh5A01fmkE8VKxGJSBZ1M6yEUlLGlv/Oa/qyc/+fUxAW7mkZ+Fb2BbMqQCls
 BCRccLK3EZSIgcb3XAuVIvpLFY46J8jse1V8q2Bj7K0Qjr4ox0zO9MsNt6joxndGnX1eJjb5vGE
 U6CbxlfVZD65j2PpyFfxr8P5QAMJuT1cEwtt0P2UKPLq9I76l+RrM3nR6xHLjUgntvS4XZVs4N3
 LZJ7GXF5LIm2GJPMfX5zTMUxnygWZODQEe2cjUxEQKuJuyhMRAWuQkOFEl9hA/X5pD1Fi2NbDeH
 rnMJ7MQsM4IKd2mf6E3TmK9F7a+ILZkPduVB86DFgJgn3BqH2tgDnus0vioKuviy4O4+l0EeFTk
 IFNYuLudW8oc25IGpx+btBgVAU52Nr5jNtedVx8KJE9AHPVHZvh7/I1obw4MEhCPfiAmSgoGYgj
 ibss0NEAO0LBjp/ynymx85+KEDUPvHuk4cdra2
X-Received: by 2002:a05:600c:a0d:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bb88826c1fmr643723325e9.32.1796042105712; 
 Mon, 30 Nov 2026 04:35:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b09bsm1685280805e9.4.2026.11.30.04.35.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:35:05 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 12:35:05 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
X-Gerrit-Change-Number: 2376
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2376?usp=email>
X-Gerrit-Commit: 95f779cc9de1e4c017cb94cbce950c1be3f50399
References: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQyMTAzMDAwLkkyMWMwNTFlNmZhN2I4OTkwNGRhMmQ0ZDZlYzQ3NzBjOTRiYzQ0YWY3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e3f29fbf17006415ab2b393e631ab4f3687d107f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY0bA-000000005M5-1zDR
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: don't crash
 on a missing list --hwid value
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
Content-Type: multipart/mixed; boundary="===============9081931902907704710=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9081931902907704710==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oi86i1ZLROE="; charset=UTF-8

--oi86i1ZLROE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2376?usp=3Demail

to review the following change=2E
=


Change subject: tapctl: don't crash on a missing list --hwid value
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl: don't crash=
 on a missing list --hwid value

"tapctl list --hwid" without a value crash=
ed in wcslen(), and a value
too long for the hardware ID buffer made memcpy=
_s() fail=2E

Warn and ignore --hwid in both cases, as the create command d=
oes=2E

Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
Signed-off-by:=
 Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/tapctl/main=2Ec
1 file c=
hanged, 13 insertions(+), 4 deletions(-)



  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/76/2376/1

diff --git a/src/tapctl/main=
=2Ec b/src/tapctl/main=2Ec
index 6697d14=2E=2E12ab270 100644
--- a/src/tapc=
tl/main=2Ec
+++ b/src/tapctl/main=2Ec
@@ -512,11 +512,20 @@
     {
        =
 if (wcsicmp(argv[i], L"--hwid") =3D=3D 0)
         {
+            if (++i =
>=3D argc)
+            {
+                fwprintf(stderr, L"--hwid option=
 requires a value=2E Ignored=2E\n");
+                break;
+            }=

+            /* leave room for the two terminating zeros */
+            s=
ize_t len =3D wcslen(argv[i]);
+            if (len > _countof(szzHwId) - 2=
)
+            {
+                fwprintf(stderr, L"--hwid value is too lo=
ng=2E Ignored=2E\n");
+                continue;
+            }
           =
  memset(szzHwId, 0, sizeof(szzHwId));
-            ++i;
-            memcp=
y_s(szzHwId,
-                     sizeof(szzHwId) - 2 * sizeof(WCHAR),
-  =
                   argv[i], wcslen(argv[i]) * sizeof(WCHAR));
+            =
wmemcpy(szzHwId, argv[i], len);
         }
         else
         {

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I21c051e6fa7b89904da2d4d=
6ec4770c94bc44af7
Gerrit-Change-Number: 2376
Gerrit-PatchSet: 1
Gerrit-Owne=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>

--oi86i1ZLROE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">tapctl: don&#39;t crash on a missing list --hwid value<=
br><br>&quot;tapctl list --hwid&quot; without a value crashed in wcslen(), =
and a value<br>too long for the hardware ID buffer made memcpy_s() fail=2E<=
br><br>Warn and ignore --hwid in both cases, as the create command does=2E<=
br><br>Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7<br>Signed-off-b=
y: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/tapctl/mai=
n=2Ec<br>1 file changed, 13 insertions(+), 4 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
76/2376/1</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/src/tapctl/main=2Ec b/src/tapctl/main=2Ec</s=
pan><br><span>index 6697d14=2E=2E12ab270 100644</span><br><span>--- a/src/t=
apctl/main=2Ec</span><br><span>+++ b/src/tapctl/main=2Ec</span><br><span>@@=
 -512,11 +512,20 @@</span><br><span>     {</span><br><span>         if (wcs=
icmp(argv[i], L&quot;--hwid&quot;) =3D=3D 0)</span><br><span>         {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (++i &gt=
;=3D argc)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 fwprintf(stderr, L&quot;--hwid option requires a value=2E Ignored=2E\n&quo=
t;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* lea=
ve room for the two terminating zeros */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            size_t len =3D wcslen(argv[i]);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            if (len &gt; _coun=
tof(szzHwId) - 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
          {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
        fwprintf(stderr, L&quot;--hwid value is too long=2E Ignored=2E\n&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
  continue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    }</span><br><span>             memset(szzHwId, 0, sizeof(szzHwId));</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            ++i;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            memcpy_s(szzHwId,<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                     s=
izeof(szzHwId) - 2 * sizeof(WCHAR),</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                     argv[i], wcslen(argv[i]) * sizeof(WCHAR)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            wmemc=
py(szzHwId, argv[i], len);</span><br><span>         }</span><br><span>     =
    else</span><br><span>         {</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail">change 2=
376</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2376 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--oi86i1ZLROE=--


--===============9081931902907704710==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9081931902907704710==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9081931902907704710==--

