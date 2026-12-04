Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B34606A32C
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HBwN9tH9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=guXQm8Hv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=nT+ZwebJ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EmVyCQwd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=C3+NHoSrnREpphWFAoNGI5Muq4+YuobZe7D0cC00Kqo=; b=HBwN9tH9GvYA0EFdVPQIEdZ8RE
	jagFCiQ5Qu+ptzEcoikkwYsDNK7fja22PMXW2a2SEWmjzhu/pqxxB7N91kbRLqbPtzGEtIY1ibH+P
	RM92G9iNl/gtR0Ka1jLm+oZvid8HJRJIBor6hd8LTXeEAsCAkFVsjWtZLmdUryWiLCuM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSn2-0000000075T-1JDv;
	Fri, 04 Dec 2026 12:53:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZSn0-0000000074N-2jvU
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:53:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uq2Ahe9buLy3up1ps8li/SUfEHxIzHQ40D63OUiJl64=; b=guXQm8HvS/qYVtF4gHbit4FJff
 PmvYiDLq0rH3b2U/Ty1jY7XUBhBU7TxTm4/3B5uQg+50kSP6THYwNkYvuacMBTsFR7hyuCie9UMm3
 ttw0USWGAA8DBDOJmKu0t+ABE+87+Exstac7nPvsNjVxKvEldnfLqgl3irNFVKGtuwiY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uq2Ahe9buLy3up1ps8li/SUfEHxIzHQ40D63OUiJl64=; b=nT+ZwebJLUUg79CgqXlRZB5AKY
 4dBXzX16znUuKyU+GppEWmUJWqJ6ANh7m+dlP7E7O968xvyUoXmacDMiVxDuo8K8zzk76Xl4svIpN
 6yFPcFIsydkKc9rCgx7qM9dqsXttYyterNrZDCPVafoqRonuAo2/JP1DaV7TcluF3eqI=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZSmm-000000000DE-3qHE for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 12:53:14 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so822788f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 04:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796388786; x=1796993586; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uq2Ahe9buLy3up1ps8li/SUfEHxIzHQ40D63OUiJl64=;
 b=EmVyCQwdXziGB58GkOMIJEx/3WiDpI/7ShRPIMlpI02wp2Una8YADQYARVKfB35xAu
 Z6xwqfs7MAPIlGBABR8diKfdQe0o3q3ctcdI/jRSd5onMZEkuL6yS2bDTxV9Bp1EOe7b
 jyfMNZghKZ8FaaGJUnt31fqQzbI4X0GB0Qv6ogQ58l1XI6TuAiDv3Rwk4dyjAJabwEE+
 SPz636o12A4jb5eb7mHXIEDDWubmtW13qgp6DJ5PMznNyLfSjpSkEpw5rzOm/L52dDAk
 KJmbXsf/PvuWdtTqD0hVEY34xZB9jbIy9QExxJ7/qJG2QtMlkYI3IBarNAIq/iskXR5f
 lTAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796388786; x=1796993586;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uq2Ahe9buLy3up1ps8li/SUfEHxIzHQ40D63OUiJl64=;
 b=zr/roZVjZx/qF4Ibw4skW6eMdW1EFcXSbl3q+YEief9pFG6EO/xuvmW/e0rwkQRVrm
 cwbT3YgCGI45Zhm0pt4xQPW2yjucpWzqrfAXcxJNOlFXB5R6U+WrXc6oeKonEHLjQlng
 /tr/Mjl92FG16bvzX/m0OEQXH/ciO5Q3ZLXYnsjKtHx346IfTMxOXqm29YQzXrH3ZuPb
 dWjZFE1YafYz94L8sdkF6IVnlW1eBInSKpeqmluQRY3gvAicFwi9U0yFrsQvCE9uh7Yn
 HMvkbWXRJ85iZekM3wxWFEvRSovYNQVbHy7KVeRP1NI9pdm3D8QJbq930nI3FyPAubTB
 NHuA==
X-Gm-Message-State: APuU4Z9cjLzNJkSl6AuYhW5pAX2VsMDkmbOkyicHb6W98L3n+GIpTdQr
 9B/noqNez6Y8KNy1Zc0/SWgA2yd9FdUHz3fyHe2Bcs5Bx+QA0gaCF4c3sjlpe0bi5J07wRxReLd
 LgaRnH/PRr2pkEy7jptmUDHdKYGdzRUtEW+j8jQduNWlC91IqJEkIffKe2iWdEoau/rVdh3enCv
 SKgvmSkA==
X-Gm-Gg: AZFdTZclJLzKAvUqGfldsX0CTNbyw/3WZlG/Ygifwe9JdiofTvvn7yN8goLQILMsar0
 e57kM9c6ZLhpyK77TkXPjogbWbSTsrQdE5SBtjA2d3GZCvhu9Qb2q0Yy93tuL7KwC5eyNxdSotJ
 sWaIW15veKdWCYvDEYtFmGbeYv6VIF6EFlOmmDqIEkEn5q2VghhvaoUEyC+0kZVWi07fuRazoXf
 J/bNpW97iJPUJzQIzF5twnjnO7FEryL2HBVQotS+DjFbcwfYQDRcJvaWomvKjWg64YNSWbB1zhr
 aXfnbrRrScEl8ELugDe47EdgWfaNizpELkCd7nt6EuCtaALdj2h/hBWbS/iYDfvEkaClS879vgg
 JPqME9uXAh1gqixn37PjyW7qHMGmzMqN4VfpMuM0qiVapJ8Ym+lkwf7zsxcKJdFeGQTrlpuKFzv
 wTnZZ1mWFHLI2zu5Iw1Ko9yGWJY7E9cQSwtStFN7LUZqnEyC/Eo4A7OFnDofccaVI4LiW389cVB
 fn6OuubPC6e7nkKWWQffSJA8kNyYvNuBqSoMM4RUT5N2ZCdAKr70IzjfIxZPgmc4eL3M+vyoOmp
 yAMICgQBZb3LvFAe+zzlV1LjdYfBXaHPjtVggenGkSoVJcR8BvVtkQ6J3OZpqANf/cQnIrZpC1I
 6y1YtdII0kq0kzh8DJl7ez5oc9JX+vfO7QBo/PE8fnsUDRW5RG0W8/mjto3AnF0uYnFsr9Zs/8Y
 q3fDA6CN/aCYX38g==
X-Received: by 2002:a05:6000:2286:b0:4a6:c5f4:cdf7 with SMTP id
 ffacd0b85a97d-4d1e291c30cmr3988257f8f.5.1796388786009; 
 Fri, 04 Dec 2026 04:53:06 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c9bsm5345409f8f.3.2026.12.04.04.53.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 04:53:05 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 12:53:05 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
X-Gerrit-Change-Number: 2407
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2407?usp=email>
X-Gerrit-Commit: 3e92124c4b8b2e7952a61cfd36054e13388ed662
References: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzE3MjM5MDAwLkk1NDRjNGZlMGZlNWE5MDNiMTIzMzJjOWQ2NzM3MGM3NzRmMzViOTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d485efe943a33659519748d3a5e1dec3d7a7f3d2-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZSmm-000000000DE-3qHE
Subject: [Openvpn-devel] [S] Change in openvpn[master]: GHA: Maintenance
 update December 2026
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1288512674775822818=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1288512674775822818==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WqipjSbMpaA="; charset=UTF-8

--WqipjSbMpaA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2407?usp=3Demail

to review the following change=2E
=


Change subject: GHA: Maintenance update December 2026
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

GHA: Maintenance update Decembe=
r 2026

Contains the following renovate updates:
- chore(deps): update depe=
ndency aws/aws-lc to v5=2E15=2E0
- chore(deps): update dependency libressl/=
portable to v4=2E4=2E1
- chore(deps): update dependency mbed-tls/mbedtls to=
 v4=2E3=2E0
- chore(deps): update github actions
- chore(deps): update vcpk=
g digest to aa51188

Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
S=
igned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M =2Egithub/w=
orkflows/build=2Eyaml
1 file changed, 14 insertions(+), 14 deletions(-)



=
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/07/2407/=
1

diff --git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/buil=
d=2Eyaml
index 19c78e9=2E=2E1dc87f5 100644
--- a/=2Egithub/workflows/build=
=2Eyaml
+++ b/=2Egithub/workflows/build=2Eyaml
@@ -19,7 +19,7 @@
         r=
un: pre-commit run -a --show-diff-on-failure || true
       - name: Check f=
or changes
         run: git diff --output=3Dformat-changes=2Epatch
-      =
- uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # =
v7=2E0=2E1
+      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d229=
62f4752f3646cd9 # v7=2E0=2E2
         with:
           archive: false
     =
      path: format-changes=2Epatch
@@ -41,11 +41,11 @@
       VCPKG_ROOT: $=
{{ github=2Eworkspace }}/vcpkg
       VCPKG_INSTALLED_DIR: ${{ github=2Ewor=
kspace }}/vcpkg/installed
       VCPKG_BINARY_SOURCES: clear;default,readwr=
ite
-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8
+ =
     VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef9663697914f94e2855
     ste=
ps:
       - name: Checkout OpenVPN
         uses: actions/checkout@3d3c42e=
5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1
-      - uses: lukka/get-cma=
ke@fffaaafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2
+      - uses: luk=
ka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1
       -=
 name: Setup vcpkg
         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c022a9=
a03bd7a427fb6a2 # v11=2E6
         with:
@@ -92,14 +92,14 @@
     env:
    =
   VCPKG_ROOT: ${{ github=2Eworkspace }}/vcpkg
       VCPKG_BINARY_SOURCES:=
 clear;default,readwrite
-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e=
5eb32a2617538049c8
+      VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef966369=
7914f94e2855
     steps:
       - name: Install dependencies
         run: =
sudo apt update && sudo apt install -y mingw-w64 unzip build-essential wget=
 python3-docutils man2html-base
       - name: Checkout OpenVPN
         us=
es: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1
=
 
-      - uses: lukka/get-cmake@fffaaafeea488556c2c12dad60690008bc1caacb #=
 v4=2E4=2E2
+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3e98=
257ecdc4 # v4=2E5=2E1
       - name: Setup vcpkg
         uses: lukka/run-v=
cpkg@b1a0dd252f06b9e25b3c022a9a03bd7a427fb6a2 # v11=2E6
         with:
@@ -=
123,7 +123,7 @@
           buildPreset: mingw-${{ matrix=2Earch }}
        =
   buildPresetAdditionalArgs: "['--config ${{ matrix=2Ebuild }}']"
 
-     =
 - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a #=
 v7=2E0=2E1
+      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d22=
962f4752f3646cd9 # v7=2E0=2E2
         with:
           name: openvpn-mingw=
-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}
           path: |
@@ -131,7 +1=
31,7 @@
             ${{ github=2Eworkspace }}/out/build/mingw/${{ matrix=
=2Earch }}/**/${{ matrix=2Ebuild }}/*=2Edll
             !${{ github=2Ework=
space }}/out/build/mingw/${{ matrix=2Earch }}/**/${{ matrix=2Ebuild }}/test=
_*=2Eexe
 
-      - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1=
c64a875d1fc6a0a # v7=2E0=2E1
+      - uses: actions/upload-artifact@cf430e0=
30ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2
         with:
           na=
me: openvpn-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}-tests
        =
   path: |
@@ -153,7 +153,7 @@
       - name: Checkout OpenVPN
         use=
s: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1
 =
      - name: Retrieve mingw unittest
-        uses: actions/download-artif=
act@3e5f45b2cfb9172054b4087a40e8e0b5a5461e7c # v8=2E0=2E1
+        uses: ac=
tions/download-artifact@9000827ccba6bdab643e8b6fd33ac0654aef8333 # v8=2E0=
=2E2
         with:
           name: openvpn-mingw-${{ matrix=2Earch }}-${{=
 matrix=2Ebuild }}-tests
           path: unittests
@@ -292,12 +292,12 @@
 =
      env:
         BUILD_CONFIGURATION: Release
         VCPKG_BINARY_SOUR=
CES: clear;default,readwrite
-        VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede=
4bc51e5eb32a2617538049c8
+        VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21f=
ef9663697914f94e2855
 
       runs-on: windows-2025-vs2026
       steps:
  =
     - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=
=2E0=2E1
-      - uses: lukka/get-cmake@fffaaafeea488556c2c12dad60690008bc1=
caacb # v4=2E4=2E2
+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b9=
ddd3e98257ecdc4 # v4=2E5=2E1
 
       - name: Install rst2html
         run=
: python -m pip install --upgrade pip docutils
@@ -336,7 +336,7 @@
        =
   configurePresetAdditionalArgs: "['-GVisual Studio 18 2026']"
           =
testPresetAdditionalArgs: "['--output-on-failure']"
 
-      - uses: action=
s/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1
+  =
    - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd=
9 # v7=2E0=2E2
         with:
           name: openvpn-msvc-${{ matrix=2Ear=
ch }}
           path: |
@@ -353,7 +353,7 @@
       ovpnlibdesc: LibreSSL
 =
      # versioning=3Dsemver-coerced
       ghrepo: libressl/portable
-     =
 gitref: v4=2E3=2E2
+      gitref: v4=2E4=2E1
       libconfigure: "LIBRESS=
L_GIT_OPTIONS=3D--no-single-branch =2E/autogen=2Esh && =2E/configure --pref=
ix=3D$LIBPREFIX"
 
   openssl4:
@@ -374,7 +374,7 @@
       ovpnlibdesc: mbe=
d TLS 4=2E
       # versioning=3Dsemver-coerced
       ghrepo: Mbed-TLS/mbe=
dtls
-      gitref: v4=2E2=2E0
+      gitref: v4=2E3=2E0
       libconfigur=
e: cmake -B build -DCMAKE_INSTALL_PREFIX=3D$LIBPREFIX
       libmake: cmake=
 --build build
       libinstall: sudo cmake --install build
@@ -387,7 +387=
,7 @@
       ovpnlibdesc: AWS-LC
       # versioning=3Dsemver-coerced
     =
  ghrepo: aws/aws-lc
-      gitref: v5=2E9=2E0
+      gitref: v5=2E15=2E0
 =
      libconfigure: cmake -B build -GNinja -DCMAKE_BUILD_TYPE=3DRelease -DC=
MAKE_INSTALL_PREFIX=3D"$LIBPREFIX" -DBUILD_SHARED_LIBS=3D1
       libmake: =
cmake --build build
       libinstall: sudo cmake --install build

-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d6=
7370c774f35b943
Gerrit-Change-Number: 2407
Gerrit-PatchSet: 1
Gerrit-Owner:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--WqipjSbMpaA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">GHA: Maintenance update December 2026<br><br>Contains the =
following renovate updates:<br>- chore(deps): update dependency aws/aws-lc =
to v5=2E15=2E0<br>- chore(deps): update dependency libressl/portable to v4=
=2E4=2E1<br>- chore(deps): update dependency mbed-tls/mbedtls to v4=2E3=2E0=
<br>- chore(deps): update github actions<br>- chore(deps): update vcpkg dig=
est to aa51188<br><br>Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943<=
br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<=
br>M =2Egithub/workflows/build=2Eyaml<br>1 file changed, 14 insertions(+), =
14 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/07/2407/1</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=2Egithub/=
workflows/build=2Eyaml b/=2Egithub/workflows/build=2Eyaml</span><br><span>i=
ndex 19c78e9=2E=2E1dc87f5 100644</span><br><span>--- a/=2Egithub/workflows/=
build=2Eyaml</span><br><span>+++ b/=2Egithub/workflows/build=2Eyaml</span><=
br><span>@@ -19,7 +19,7 @@</span><br><span>         run: pre-commit run -a =
--show-diff-on-failure || true</span><br><span>       - name: Check for cha=
nges</span><br><span>         run: git diff --output=3Dformat-changes=2Epat=
ch</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actio=
ns/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/=
upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span=
><br><span>         with:</span><br><span>           archive: false</span><=
br><span>           path: format-changes=2Epatch</span><br><span>@@ -41,11 =
+41,11 @@</span><br><span>       VCPKG_ROOT: ${{ github=2Eworkspace }}/vcpk=
g</span><br><span>       VCPKG_INSTALLED_DIR: ${{ github=2Eworkspace }}/vcp=
kg/installed</span><br><span>       VCPKG_BINARY_SOURCES: clear;default,rea=
dwrite</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      VCPKG_GIT=
_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+      VCPKG_GIT_COMMIT_ID: aa51188912cc66=
22d21fef9663697914f94e2855</span><br><span>     steps:</span><br><span>    =
   - name: Checkout OpenVPN</span><br><span>         uses: actions/checkout=
@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-      - uses: lukka/get-cmake@fffaaafeea48=
8556c2c12dad60690008bc1caacb # v4=2E4=2E2</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73=
b9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><span>       - name: Setup vcpkg</=
span><br><span>         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c022a9a03b=
d7a427fb6a2 # v11=2E6</span><br><span>         with:</span><br><span>@@ -92=
,14 +92,14 @@</span><br><span>     env:</span><br><span>       VCPKG_ROOT: =
${{ github=2Eworkspace }}/vcpkg</span><br><span>       VCPKG_BINARY_SOURCES=
: clear;default,readwrite</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+      VCPKG_GIT_COMMIT_=
ID: aa51188912cc6622d21fef9663697914f94e2855</span><br><span>     steps:</s=
pan><br><span>       - name: Install dependencies</span><br><span>         =
run: sudo apt update &amp;&amp; sudo apt install -y mingw-w64 unzip build-e=
ssential wget python3-docutils man2html-base</span><br><span>       - name:=
 Checkout OpenVPN</span><br><span>         uses: actions/checkout@3d3c42e5a=
ac5ba805825da76410c181273ba90b1 # v7=2E0=2E1</span><br><span> </span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-      - uses: lukka/get-cmake@fffa=
aafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+      - uses: lukka/get-cmake@a1a8216777d3cbb=
f5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><span>       - name: Setup=
 vcpkg</span><br><span>         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c0=
22a9a03bd7a427fb6a2 # v11=2E6</span><br><span>         with:</span><br><spa=
n>@@ -123,7 +123,7 @@</span><br><span>           buildPreset: mingw-${{ mat=
rix=2Earch }}</span><br><span>           buildPresetAdditionalArgs: &quot;[=
&#39;--config ${{ matrix=2Ebuild }}&#39;]&quot;</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/upload-ar=
tifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/upload-artif=
act@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><br><span> =
        with:</span><br><span>           name: openvpn-mingw-${{ matrix=2Ea=
rch }}-${{ matrix=2Ebuild }}</span><br><span>           path: |</span><br><=
span>@@ -131,7 +131,7 @@</span><br><span>             ${{ github=2Eworkspac=
e }}/out/build/mingw/${{ matrix=2Earch }}/**/${{ matrix=2Ebuild }}/*=2Edll<=
/span><br><span>             !${{ github=2Eworkspace }}/out/build/mingw/${{=
 matrix=2Earch }}/**/${{ matrix=2Ebuild }}/test_*=2Eexe</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/u=
pload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/uplo=
ad-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><br=
><span>         with:</span><br><span>           name: openvpn-mingw-${{ ma=
trix=2Earch }}-${{ matrix=2Ebuild }}-tests</span><br><span>           path:=
 |</span><br><span>@@ -153,7 +153,7 @@</span><br><span>       - name: Check=
out OpenVPN</span><br><span>         uses: actions/checkout@3d3c42e5aac5ba8=
05825da76410c181273ba90b1 # v7=2E0=2E1</span><br><span>       - name: Retri=
eve mingw unittest</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     uses: actions/download-artifact@3e5f45b2cfb9172054b4087a40e8e0b5a5461e=
7c # v8=2E0=2E1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    uses: actions/download-artifact@9000827ccba6bdab643e8b6fd33ac0654aef833=
3 # v8=2E0=2E2</span><br><span>         with:</span><br><span>           na=
me: openvpn-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}-tests</span><b=
r><span>           path: unittests</span><br><span>@@ -292,12 +292,12 @@</s=
pan><br><span>       env:</span><br><span>         BUILD_CONFIGURATION: Rel=
ease</span><br><span>         VCPKG_BINARY_SOURCES: clear;default,readwrite=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        VCPKG_GIT_COM=
MIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        VCPKG_GIT_COMMIT_ID: aa51188912cc6622d=
21fef9663697914f94e2855</span><br><span> </span><br><span>       runs-on: w=
indows-2025-vs2026</span><br><span>       steps:</span><br><span>       - u=
ses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: lukka/g=
et-cmake@fffaaafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+      - uses: lukka/get-cmake@a1=
a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><span> </span=
><br><span>       - name: Install rst2html</span><br><span>         run: py=
thon -m pip install --upgrade pip docutils</span><br><span>@@ -336,7 +336,7=
 @@</span><br><span>           configurePresetAdditionalArgs: &quot;[&#39;-=
GVisual Studio 18 2026&#39;]&quot;</span><br><span>           testPresetAdd=
itionalArgs: &quot;[&#39;--output-on-failure&#39;]&quot;</span><br><span> <=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/=
upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/upl=
oad-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><b=
r><span>         with:</span><br><span>           name: openvpn-msvc-${{ ma=
trix=2Earch }}</span><br><span>           path: |</span><br><span>@@ -353,7=
 +353,7 @@</span><br><span>       ovpnlibdesc: LibreSSL</span><br><span>   =
    # versioning=3Dsemver-coerced</span><br><span>       ghrepo: libressl/p=
ortable</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      gitref: =
v4=2E3=2E2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      git=
ref: v4=2E4=2E1</span><br><span>       libconfigure: &quot;LIBRESSL_GIT_OPT=
IONS=3D--no-single-branch =2E/autogen=2Esh &amp;&amp; =2E/configure --prefi=
x=3D$LIBPREFIX&quot;</span><br><span> </span><br><span>   openssl4:</span><=
br><span>@@ -374,7 +374,7 @@</span><br><span>       ovpnlibdesc: mbed TLS 4=
=2E</span><br><span>       # versioning=3Dsemver-coerced</span><br><span>  =
     ghrepo: Mbed-TLS/mbedtls</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-      gitref: v4=2E2=2E0</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+      gitref: v4=2E3=2E0</span><br><span>       libconfigure: =
cmake -B build -DCMAKE_INSTALL_PREFIX=3D$LIBPREFIX</span><br><span>       l=
ibmake: cmake --build build</span><br><span>       libinstall: sudo cmake -=
-install build</span><br><span>@@ -387,7 +387,7 @@</span><br><span>       o=
vpnlibdesc: AWS-LC</span><br><span>       # versioning=3Dsemver-coerced</sp=
an><br><span>       ghrepo: aws/aws-lc</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-      gitref: v5=2E9=2E0</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+      gitref: v5=2E15=2E0</span><br><span>       libc=
onfigure: cmake -B build -GNinja -DCMAKE_BUILD_TYPE=3DRelease -DCMAKE_INSTA=
LL_PREFIX=3D&quot;$LIBPREFIX&quot; -DBUILD_SHARED_LIBS=3D1</span><br><span>=
       libmake: cmake --build build</span><br><span>       libinstall: sudo=
 cmake --install build</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail">change 2407</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none=
"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branc=
h: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I544c4fe0fe=
5a903b12332c9d67370c774f35b943 </div>
<div style=3D"display:none"> Gerrit-C=
hange-Number: 2407 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 <=
/div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;fran=
k@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--WqipjSbMpaA=--


--===============1288512674775822818==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1288512674775822818==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1288512674775822818==--

