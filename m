Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343CC606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 22:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=k/rFqBEh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A48zSmg3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jsrMV81U;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GE2cI/8D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yGHhBCXabMkQW2dCMjM8vAk0o0RLhQsPILLGXvwUQyw=; b=k/rFqBEh901Z0+UuAXW0iwlsU7
	I7l6IdqAa11GBxI9qSdaqFOakUMAbJIWzEAl/Ndvkf0hkmUyC8KH9xIoH+px6VxFgxG8qJVWz7YnJ
	Sa4MJH1aOEo2R4Uui/ENH9i6z6dWqwnroaHWbL/7oAd3XMTCy68Wre8kCeFq7OYrenzE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZyYG-0000000043f-3iOj;
	Sat, 05 Dec 2026 22:48:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZyYE-0000000043L-0zm7
 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 22:48:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xyiZSyuEg/UKmAOB8D7nBYvfrCYyU8Zkpq1AgZ0xNZM=; b=A48zSmg3uAjDrxX74HkZlU1ty1
 hJUK8uOeP0iPJgfusGjt95MVhg0Fce2LBH5SxJxrGsVATIn+v6662lX/GylQHc9sm3FFfzW42E4bZ
 tXPt6iv/fmkWnVWgbVPfGsMsV10VB6de5nUa3jugbkxbO195hddDMxjcNUAL6mmp75/A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xyiZSyuEg/UKmAOB8D7nBYvfrCYyU8Zkpq1AgZ0xNZM=; b=jsrMV81UrgAmYCVInC/aTAY1Zp
 LU5hASEUPyTZznQRJE41xsl0OvaiN7Ey7h+vtxJ8TYVh74WeRLs7HWKsK+AvUCBEEVaxMckhO7lO1
 i8mbk/6L7qK13/vlRz6F/U+By9niPKU1CYuwxSrXQZohIoblCs0OXzW41FlYEhHQJvIo=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZyYC-000000001yp-0eKe for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 22:48:18 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so1700298f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 14:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796510889; x=1797115689; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xyiZSyuEg/UKmAOB8D7nBYvfrCYyU8Zkpq1AgZ0xNZM=;
 b=GE2cI/8DU/CLgGy9bP4ve1X0kfgZTHp1vYIgpeP8V6uRwFL82yg//hIIvV0DXSgy7c
 UXrZWYZ9ZbMoLj6ldTcJQVWHCv1+9J7ww5isoEVWCkMbz8s6SVesFNDpOmsFlifdF+HT
 L5JnF6Dm8Lcq6ATors89Egb4csYU4Rl9N6e3/baxwu38qX2AIZe0zz3hoYAGecr3yGuI
 XvJlDyqntigqOo3AamdHMCXNohP3kG3i90idiKvuD+5lGK2mdCknV4jRm5ZLn2lJaGEA
 YR3BkVOymaWANpyrM1lHkZIxP35iKAdmgYf5ikykJKJGvi6uiI80pPSyDh2eGVbDRiza
 vsyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796510889; x=1797115689;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xyiZSyuEg/UKmAOB8D7nBYvfrCYyU8Zkpq1AgZ0xNZM=;
 b=ndZLtrfuovZpReKo+uhmzPHdiKiFSxDuGiEtBvKpv3UJ2AvAmFWbnYpkFC7adrs7Nk
 J0/xyO6KEqmjQReS2jSx/y1SgAoeTF0Si3Sp8ToffDHJN+g0ycomYfpQbklj7efCUr6E
 jTkSXqsbBsQ/PeGfPY8VOQ2oU0H9rFUe6h92n6rrFmn/nBsqzHhuB0wi6G5R4bN7AxPX
 +wbIzzxso3RuAX/fn+ejYVkvOo7dj4Q7FHAp/mlpfu60OawmTM2mcqsPL255sWdduPoz
 UTNMidi8EKv+F5wiKjZBeDKXy7bOnPJ6hEoubHG+25F+FePSPotsMle8FVLDI1WtgBLT
 SsGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE53F0oknXFAgubJ8NjMriQTnDAFBdT1dpqEjCOrkhngkVSApc5rLPLcig8v+ygp8qagb/S3zRAw6yxvyHL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uENksJPbGOCQ7IZ4Hh7TnLM2Cs0ZnrjcrBghORkCca/AWa/72bf
 6wK3d88hAIIfMfrHOOAfsZ2JjlYasdV/kwC48JB1Go/VfgC+R1HTsR75SFpngDbg6Ba1dVKAVKL
 hc4X2Ujwn9PFYY0CyK+AWNXLek+AwjYtx4Vabd+40ZHQ+qq6xRQHjHdWT7O5gdx8SsuSW
X-Gm-Gg: AZFdTZc9HqDewcnf+AZ7poy57+/aAhUkwx7fr6Fw7+X0YFsuPl9VPVMERKLX1q5JSsv
 jZoZAtIiPjWQfGJaQGE9ynCH8W80TpFNVHEpxeSdJbeQcOYzH4iCMbn046dRkDi0mznD2ctW5cS
 TtF5+cJ1pOKqOTsyVp6M6ja5JveMOFApLEjkDjNSMMofBNVQ8FRvdoNeGDhaQooZyU4ng4bG1M6
 xbG9vqZwXxLHx32YAcXyBDB2W8IW+OM3egrv+p+Oevzw+nNAUH5wszYnzvr1h4kuZj1EU7BblRW
 mD7xCU+4RUyS6yPY92oxcf36zD4Sw8vqF6Ckjlz03CuR3ofc81zwyFX5SIUysnvEdbkkpDmNKdb
 8gjtkXiI8+MdFeVdvj3ZNb7J8cuVoAzm9G43HahbyPdWuxuMDK7tedZyHLuTX1hpeQOvMy1/Igg
 k8MQ6tzPdVRDvJNlmiyaJtXNf0lkSoolmXTxgS/4DVnEIFd49dZ8pbQHJuIh13IKR2CHcqOQalY
 HI7s4ey9ewVh307BBEMa9c3wFn8DKjitOS0g4qZGJ+bO790Mb68krNlXgBasQZ1Y0FpAtzTph63
 vSbcRPElR1YXnu0xdmPaAhwAZRI3hAyksTxTFk/DLZQdJhwRWPxU1lBNT5SYtQZlACcsXDPHGYU
 xcqrbAfYAhyTcq2XVsYbUszMLCTWZrObCmVLaYxKMaGhaY0godx40P0RTpQxkg16si0TgoWVLIM
 ph/9DZ4YRSnrnDQgxeVkUCrmmZ17PqHg2fU1/u
X-Received: by 2002:a5d:48c6:0:b0:4d0:84bb:1907 with SMTP id
 ffacd0b85a97d-4d1e974dfc9mr10192605f8f.25.1796510889322; 
 Sat, 05 Dec 2026 14:48:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0c9sm13012214f8f.28.2026.12.05.14.48.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 14:48:09 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 5 Dec 2026 22:48:08 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
X-Gerrit-Change-Number: 2407
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2407?usp=email>
X-Gerrit-Commit: fb0752258e1acf9f0d241f6157f735aef122de05
In-Reply-To: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
References: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzE3MjM5MDAwLkk1NDRjNGZlMGZlNWE5MDNiMTIzMzJjOWQ2NzM3MGM3NzRmMzViOTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2445577c3e6940ccc8dab4964f93b60437a21090-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZyYC-000000001yp-0eKe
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 yura.uddr@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9024285821193962736=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9024285821193962736==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0rxrdoDVgZw="; charset=UTF-8

--0rxrdoDVgZw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2407?usp=3Demail )

Change subject: GHA: Maintenance update Dec=
ember 2026
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

G=
HA: Maintenance update December 2026

Contains the following renovate updat=
es:
- chore(deps): update dependency aws/aws-lc to v5=2E15=2E0
- chore(deps=
): update dependency libressl/portable to v4=2E4=2E1
- chore(deps): update =
dependency mbed-tls/mbedtls to v4=2E3=2E0
- chore(deps): update github acti=
ons
- chore(deps): update vcpkg digest to aa51188

Also use latest Ubuntu r=
unner (26=2E04) for SSLlib builds=2E

Change-Id: I544c4fe0fe5a903b12332c9d6=
7370c774f35b943
Signed-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Acked-by: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2407
Message-Id: <20261204175518=2E612-1-ger=
t@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@l=
ists=2Esourceforge=2Enet/msg42469=2Ehtml
Signed-off-by: Gert Doering <gert@=
greenie=2Emuc=2Ede>
---
M =2Egithub/workflows/build=2Eyaml
M =2Egithub/work=
flows/test-ssllib=2Eyml
2 files changed, 15 insertions(+), 15 deletions(-)
=




diff --git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/bui=
ld=2Eyaml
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
diff --gi=
t a/=2Egithub/workflows/test-ssllib=2Eyml b/=2Egithub/workflows/test-ssllib=
=2Eyml
index 64607cf=2E=2E53878cf 100644
--- a/=2Egithub/workflows/test-ssl=
lib=2Eyml
+++ b/=2Egithub/workflows/test-ssllib=2Eyml
@@ -42,7 +42,7 @@
   =
  strategy:
       fail-fast: false
       matrix:
-        os: [ubuntu-24=
=2E04]
+        os: [ubuntu-26=2E04]
         build: [normal, asan]
       =
  include:
           - build: asan

-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2407?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
Gerrit-Change-Num=
ber: 2407
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>

--0rxrdoDVgZw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2407?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">GHA: Maintenance update December 2=
026<br><br>Contains the following renovate updates:<br>- chore(deps): updat=
e dependency aws/aws-lc to v5=2E15=2E0<br>- chore(deps): update dependency =
libressl/portable to v4=2E4=2E1<br>- chore(deps): update dependency mbed-tl=
s/mbedtls to v4=2E3=2E0<br>- chore(deps): update github actions<br>- chore(=
deps): update vcpkg digest to aa51188<br><br>Also use latest Ubuntu runner =
(26=2E04) for SSLlib builds=2E<br><br>Change-Id: I544c4fe0fe5a903b12332c9d6=
7370c774f35b943<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=
=2Ecom&gt;<br>Acked-by: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt;<br>G=
errit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407<br>Message-Id: &=
lt;20261204175518=2E612-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42469=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M =2Egithub/workflows/build=2Eyaml<br>M =2Egithub/workflows/test-ssllib=2E=
yml<br>2 files changed, 15 insertions(+), 15 deletions(-)<br><br></pre>
<pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/build=
=2Eyaml</span><br><span>index 19c78e9=2E=2E1dc87f5 100644</span><br><span>-=
-- a/=2Egithub/workflows/build=2Eyaml</span><br><span>+++ b/=2Egithub/workf=
lows/build=2Eyaml</span><br><span>@@ -19,7 +19,7 @@</span><br><span>       =
  run: pre-commit run -a --show-diff-on-failure || true</span><br><span>   =
    - name: Check for changes</span><br><span>         run: git diff --outp=
ut=3Dformat-changes=2Epatch</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-      - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a87=
5d1fc6a0a # v7=2E0=2E1</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3=
646cd9 # v7=2E0=2E2</span><br><span>         with:</span><br><span>        =
   archive: false</span><br><span>           path: format-changes=2Epatch</=
span><br><span>@@ -41,11 +41,11 @@</span><br><span>       VCPKG_ROOT: ${{ g=
ithub=2Eworkspace }}/vcpkg</span><br><span>       VCPKG_INSTALLED_DIR: ${{ =
github=2Eworkspace }}/vcpkg/installed</span><br><span>       VCPKG_BINARY_S=
OURCES: clear;default,readwrite</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049=
c8</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      VCPKG_GIT_C=
OMMIT_ID: aa51188912cc6622d21fef9663697914f94e2855</span><br><span>     ste=
ps:</span><br><span>       - name: Checkout OpenVPN</span><br><span>       =
  uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=
=2E1</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: luk=
ka/get-cmake@fffaaafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+      - uses: lukka/get-cmak=
e@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><span>   =
    - name: Setup vcpkg</span><br><span>         uses: lukka/run-vcpkg@b1a0=
dd252f06b9e25b3c022a9a03bd7a427fb6a2 # v11=2E6</span><br><span>         wit=
h:</span><br><span>@@ -92,14 +92,14 @@</span><br><span>     env:</span><br>=
<span>       VCPKG_ROOT: ${{ github=2Eworkspace }}/vcpkg</span><br><span>  =
     VCPKG_BINARY_SOURCES: clear;default,readwrite</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc=
51e5eb32a2617538049c8</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+      VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef9663697914f94e2855</span=
><br><span>     steps:</span><br><span>       - name: Install dependencies<=
/span><br><span>         run: sudo apt update &amp;&amp; sudo apt install -=
y mingw-w64 unzip build-essential wget python3-docutils man2html-base</span=
><br><span>       - name: Checkout OpenVPN</span><br><span>         uses: a=
ctions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-      - u=
ses: lukka/get-cmake@fffaaafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+      - uses: lukka/=
get-cmake@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><=
span>       - name: Setup vcpkg</span><br><span>         uses: lukka/run-vc=
pkg@b1a0dd252f06b9e25b3c022a9a03bd7a427fb6a2 # v11=2E6</span><br><span>    =
     with:</span><br><span>@@ -123,7 +123,7 @@</span><br><span>           b=
uildPreset: mingw-${{ matrix=2Earch }}</span><br><span>           buildPres=
etAdditionalArgs: &quot;[&#39;--config ${{ matrix=2Ebuild }}&#39;]&quot;</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
- uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # =
v7=2E0=2E1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      - u=
ses: actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=
=2E0=2E2</span><br><span>         with:</span><br><span>           name: op=
envpn-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}</span><br><span>    =
       path: |</span><br><span>@@ -131,7 +131,7 @@</span><br><span>        =
     ${{ github=2Eworkspace }}/out/build/mingw/${{ matrix=2Earch }}/**/${{ =
matrix=2Ebuild }}/*=2Edll</span><br><span>             !${{ github=2Eworksp=
ace }}/out/build/mingw/${{ matrix=2Earch }}/**/${{ matrix=2Ebuild }}/test_*=
=2Eexe</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-      - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1=
fc6a0a # v7=2E0=2E1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3646=
cd9 # v7=2E0=2E2</span><br><span>         with:</span><br><span>           =
name: openvpn-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}-tests</span>=
<br><span>           path: |</span><br><span>@@ -153,7 +153,7 @@</span><br>=
<span>       - name: Checkout OpenVPN</span><br><span>         uses: action=
s/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1</span><br>=
<span>       - name: Retrieve mingw unittest</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        uses: actions/download-artifact@3e5f45b2cfb9=
172054b4087a40e8e0b5a5461e7c # v8=2E0=2E1</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        uses: actions/download-artifact@9000827ccba6b=
dab643e8b6fd33ac0654aef8333 # v8=2E0=2E2</span><br><span>         with:</sp=
an><br><span>           name: openvpn-mingw-${{ matrix=2Earch }}-${{ matrix=
=2Ebuild }}-tests</span><br><span>           path: unittests</span><br><spa=
n>@@ -292,12 +292,12 @@</span><br><span>       env:</span><br><span>       =
  BUILD_CONFIGURATION: Release</span><br><span>         VCPKG_BINARY_SOURCE=
S: clear;default,readwrite</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        VCPKG_GIT_CO=
MMIT_ID: aa51188912cc6622d21fef9663697914f94e2855</span><br><span> </span><=
br><span>       runs-on: windows-2025-vs2026</span><br><span>       steps:<=
/span><br><span>       - uses: actions/checkout@3d3c42e5aac5ba805825da76410=
c181273ba90b1 # v7=2E0=2E1</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-      - uses: lukka/get-cmake@fffaaafeea488556c2c12dad60690008bc1caacb=
 # v4=2E4=2E2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
- uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=
=2E1</span><br><span> </span><br><span>       - name: Install rst2html</spa=
n><br><span>         run: python -m pip install --upgrade pip docutils</spa=
n><br><span>@@ -336,7 +336,7 @@</span><br><span>           configurePresetA=
dditionalArgs: &quot;[&#39;-GVisual Studio 18 2026&#39;]&quot;</span><br><s=
pan>           testPresetAdditionalArgs: &quot;[&#39;--output-on-failure&#3=
9;]&quot;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-      - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a87=
5d1fc6a0a # v7=2E0=2E1</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3=
646cd9 # v7=2E0=2E2</span><br><span>         with:</span><br><span>        =
   name: openvpn-msvc-${{ matrix=2Earch }}</span><br><span>           path:=
 |</span><br><span>@@ -353,7 +353,7 @@</span><br><span>       ovpnlibdesc: =
LibreSSL</span><br><span>       # versioning=3Dsemver-coerced</span><br><sp=
an>       ghrepo: libressl/portable</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-      gitref: v4=2E3=2E2</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+      gitref: v4=2E4=2E1</span><br><span>       libconfi=
gure: &quot;LIBRESSL_GIT_OPTIONS=3D--no-single-branch =2E/autogen=2Esh &amp=
;&amp; =2E/configure --prefix=3D$LIBPREFIX&quot;</span><br><span> </span><b=
r><span>   openssl4:</span><br><span>@@ -374,7 +374,7 @@</span><br><span>  =
     ovpnlibdesc: mbed TLS 4=2E</span><br><span>       # versioning=3Dsemve=
r-coerced</span><br><span>       ghrepo: Mbed-TLS/mbedtls</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-      gitref: v4=2E2=2E0</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+      gitref: v4=2E3=2E0</span><br=
><span>       libconfigure: cmake -B build -DCMAKE_INSTALL_PREFIX=3D$LIBPRE=
FIX</span><br><span>       libmake: cmake --build build</span><br><span>   =
    libinstall: sudo cmake --install build</span><br><span>@@ -387,7 +387,7=
 @@</span><br><span>       ovpnlibdesc: AWS-LC</span><br><span>       # ver=
sioning=3Dsemver-coerced</span><br><span>       ghrepo: aws/aws-lc</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-      gitref: v5=2E9=2E0</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+      gitref: v5=2E15=2E0=
</span><br><span>       libconfigure: cmake -B build -GNinja -DCMAKE_BUILD_=
TYPE=3DRelease -DCMAKE_INSTALL_PREFIX=3D&quot;$LIBPREFIX&quot; -DBUILD_SHAR=
ED_LIBS=3D1</span><br><span>       libmake: cmake --build build</span><br><=
span>       libinstall: sudo cmake --install build</span><br><span>diff --g=
it a/=2Egithub/workflows/test-ssllib=2Eyml b/=2Egithub/workflows/test-sslli=
b=2Eyml</span><br><span>index 64607cf=2E=2E53878cf 100644</span><br><span>-=
-- a/=2Egithub/workflows/test-ssllib=2Eyml</span><br><span>+++ b/=2Egithub/=
workflows/test-ssllib=2Eyml</span><br><span>@@ -42,7 +42,7 @@</span><br><sp=
an>     strategy:</span><br><span>       fail-fast: false</span><br><span> =
      matrix:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
os: [ubuntu-24=2E04]</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        os: [ubuntu-26=2E04]</span><br><span>         build: [normal, asan=
]</span><br><span>         include:</span><br><span>           - build: asa=
n</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2407?usp=3Demail">change 2407</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f=
35b943 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2407 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--0rxrdoDVgZw=--


--===============9024285821193962736==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9024285821193962736==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9024285821193962736==--

