Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC59606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  5 Dec 2026 22:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LvHjwe1R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NI5ZO3qH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HL1uR3IY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Y7MFvuF7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9W4NBVjNx2QZGdutcURqWK/xxwACZIjf7aYNMYMDzu0=; b=LvHjwe1Rkiuc0ij4bvqzu7pDkW
	exViSpI1NgEqFBi57seR8+Km3u0LMLH04FaaF01LynG1/Gfq1I18IDKLV/q6ewk9OlnqjU7w8Hy+C
	MsHXQQPenmP+icXG3M4r5AHsxBotpwQFvXNQTCkWnbVcbEbGualw73oJaKIE7TNEwvQg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZyYF-000000008FU-3fDW;
	Sat, 05 Dec 2026 22:48:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZyYD-000000008FN-3Q42
 for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 22:48:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UGP/WP8oczq7PgqCb5/+KkR4OZNYjUo0siO5P+jAAhc=; b=NI5ZO3qHibkEyWe59Nbo2WFW5v
 7bNhFOOuRC6GxXZw59jkHZpOh4oUUuq2BXKP7FuziUzMkSMHFYYIDwvCqOoqslWDWFtkyNpDpFEyL
 A80x7BIjqerm2QoSrDq+0QEdAAbmCyMMCMnQs/Hnsma3nQ5OjQZY0R6Vv6QiILqZ9FU4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UGP/WP8oczq7PgqCb5/+KkR4OZNYjUo0siO5P+jAAhc=; b=HL1uR3IYLtKNYMwNdCLwp0UCSZ
 9XFdpNVqAPScSYK7Hi6+/ec9dNzmoVSIvNi5q9KWTcugzm9PU8eZFV11HDqrG3NApHF1m4crgPfPH
 37PM+kcSn5GR6+2l/EKtQoKw09c/Pix+M+Yl10ETq5Cphbw5vhoyzRKspsvXoV6INwMQ=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZyYB-0000000017W-1R9O for openvpn-devel@lists.sourceforge.net;
 Sat, 05 Dec 2026 22:48:17 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so18430335e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 05 Dec 2026 14:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796510889; x=1797115689; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UGP/WP8oczq7PgqCb5/+KkR4OZNYjUo0siO5P+jAAhc=;
 b=Y7MFvuF7XGx1xA1Ol7Kd8tOiPAkca5SqAWQxlT2k9gZooY+jqxFdF3vGfVL696/Qit
 RB5ZK04VU2brh7o/zskHVDi7uQvJaHWVYJaV3BTjwYLTs1/8E4XrhHktT8NvxT6Lucq8
 +KLHYW9BhcnakfnmFdF8eJTvVlX4IRRDJU6MWcIslcsMXw+A2sQub9OQPnRO22IB8I3D
 8NKsgNS1jaquu9yM5IdHIIhnPH2dCHaE4otj2gjWJEdq09iNxTJtaDy5Lh81hAIrbUeG
 sgyQXUthX6Xnfn752glmRVbeUHGgra1VrkiqplNFe56xLRCFp6K6YXUfKmXZGojOzZzJ
 pi/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796510889; x=1797115689;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UGP/WP8oczq7PgqCb5/+KkR4OZNYjUo0siO5P+jAAhc=;
 b=T6PjfyyLe3OSZJq4JMHIRbVImg7hdGRKgcv0CZnddtmafJ9lckaT1YXqgCVPnUTW/2
 qmV2OcnZhBQvfUWyFgv4Q79042RknIePHAI9L9EGhMvhSOTYM+Nk0Zdp2wBiozX2va7a
 lGQa8c6Q9D0PhrJ1hkCERpViMOzvCmKsg3tFlmwZaA5xWzXKzh9I0DYFmgJcdCKKVrkI
 265RJKe3WhOSoVv8NtF5PH+6XKj/h9smfGD1cpwopncBMo5LeXmR3pm8VIBDdUKHxncg
 hKcSPf7ivw/MiVf1APQuSfho0YrOO8mwefS4cg+KLPIISSg3z4+tGNIZ+vfv2wm/fPmp
 dQYQ==
X-Gm-Message-State: APuU4Z8huLWfS/W3yTk8KiVuRKXoolHM+DLBNcqFUSmy3ZQ3z7LnaNwW
 pa7Q8EXHLhxLJMB351v9612dDILryWovJKYdFQiupwzRYUQRsptbs1GyKcPZqiCtj55GV8CeRDw
 ZUcBUXIDm6oO+k8VEOpU8LQw7zEsnIG1FMfFc7DQNAKEuqtr/GoMKElT2YLZGIlgl7+Je
X-Gm-Gg: AZFdTZebfSVxCZREKYmZcILXe5iq4VuNRJweeZOfYiEYl7tQFJUb77MZGcdygOD4nRl
 uui95ipYE7/JLG2xJKcilbPPuk3UPX803AQJxlHKw3Ox8uQYYgLlpdMfJQW9Mh2WVhw3E7teohU
 Q35SdbdTauLPtM1rhkr0mrSVb9fWAVpix7lG/9cELVvjJqCFgK49Q/G9rHOVOZojVDFGcf9YaYb
 DNEKt6dEuSt3kjejhwjkY1NwvkSraeK2WTcdvcEZTRCgFABTJP9m1D8jZkkiuh67EYlPyTLPAJg
 ZUHJrQJIvCN2BLGbs9h80fKCWrBRF5z2dCwY2lqls4rpreJSNPj7XFCGEIWe4vluR7f3CnDUkEL
 qNOcxgzwZIbqK9dij4Dq49rp0Iv042WClAPsAtj2Q6P8WocPcGCZ8Xy09pOkVZpmJaAowwcPF+4
 Gl81YBLMcfMWKeZnKRb0M4XBsMcIyzI3ocuvcEJqik+M3K1F5YNZKcIiLlOXTnMWE0e7ayKV3Qp
 4aoudN/B42YKJv4m6tLZKYU6h+iAa+oTFkwLx2INXFe6F12I4hRq5s/p2IxUX+eCaU01c2CvKBH
 YzqvuXfMxDG4TyqUK0SYbT7D9L1PxTYzaXw6yhW9ocmUflwcmkr8A/AqUEknSHvv/RINeHZwme8
 k/SVBDnv3wBlCyJjprMbw3Twox1PT7K90qzDjHfcZSo6USxCv4Rv+lSR/HZ14YlD6dFlhRtgN29
 Ngxzqw7P5r7YlwkVXVrVz/Wqyq+EY3qruARqU=
X-Received: by 2002:a05:600c:3b24:b0:4bb:e633:e0f0 with SMTP id
 5b1f17b1804b1-4bbeb8d047fmr122771155e9.29.1796510888533; 
 Sat, 05 Dec 2026 14:48:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm130535225e9.15.2026.12.05.14.48.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 14:48:08 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 5 Dec 2026 22:48:06 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
X-Gerrit-Change-Number: 2407
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2407?usp=email>
X-Gerrit-Commit: fb0752258e1acf9f0d241f6157f735aef122de05
In-Reply-To: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
References: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzE3MjM5MDAwLkk1NDRjNGZlMGZlNWE5MDNiMTIzMzJjOWQ2NzM3MGM3NzRmMzViOTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2445577c3e6940ccc8dab4964f93b60437a21090-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZyYB-0000000017W-1R9O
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1397011857972501350=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1397011857972501350==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="e5jfvMX64S4="; charset=UTF-8

--e5jfvMX64S4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
407?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by Yuriy Darnobyt


Change subject: GHA: Maintenance update De=
cember 2026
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


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/07/240=
7/3

diff --git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/bu=
ild=2Eyaml
index 19c78e9=2E=2E1dc87f5 100644
--- a/=2Egithub/workflows/buil=
d=2Eyaml
+++ b/=2Egithub/workflows/build=2Eyaml
@@ -19,7 +19,7 @@
         =
run: pre-commit run -a --show-diff-on-failure || true
       - name: Check =
for changes
         run: git diff --output=3Dformat-changes=2Epatch
-     =
 - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a #=
 v7=2E0=2E1
+      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d22=
962f4752f3646cd9 # v7=2E0=2E2
         with:
           archive: false
    =
       path: format-changes=2Epatch
@@ -41,11 +41,11 @@
       VCPKG_ROOT: =
${{ github=2Eworkspace }}/vcpkg
       VCPKG_INSTALLED_DIR: ${{ github=2Ewo=
rkspace }}/vcpkg/installed
       VCPKG_BINARY_SOURCES: clear;default,readw=
rite
-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8
+=
      VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef9663697914f94e2855
     st=
eps:
       - name: Checkout OpenVPN
         uses: actions/checkout@3d3c42=
e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1
-      - uses: lukka/get-cm=
ake@fffaaafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2
+      - uses: lu=
kka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1
       =
- name: Setup vcpkg
         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c022a=
9a03bd7a427fb6a2 # v11=2E6
         with:
@@ -92,14 +92,14 @@
     env:
   =
    VCPKG_ROOT: ${{ github=2Eworkspace }}/vcpkg
       VCPKG_BINARY_SOURCES=
: clear;default,readwrite
-      VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51=
e5eb32a2617538049c8
+      VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef96636=
97914f94e2855
     steps:
       - name: Install dependencies
         run:=
 sudo apt update && sudo apt install -y mingw-w64 unzip build-essential wge=
t python3-docutils man2html-base
       - name: Checkout OpenVPN
         u=
ses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1=

 
-      - uses: lukka/get-cmake@fffaaafeea488556c2c12dad60690008bc1caacb =
# v4=2E4=2E2
+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3e9=
8257ecdc4 # v4=2E5=2E1
       - name: Setup vcpkg
         uses: lukka/run-=
vcpkg@b1a0dd252f06b9e25b3c022a9a03bd7a427fb6a2 # v11=2E6
         with:
@@ =
-123,7 +123,7 @@
           buildPreset: mingw-${{ matrix=2Earch }}
       =
    buildPresetAdditionalArgs: "['--config ${{ matrix=2Ebuild }}']"
 
-    =
  - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a =
# v7=2E0=2E1
+      - uses: actions/upload-artifact@cf430e030ddbb5b0abf93d2=
2962f4752f3646cd9 # v7=2E0=2E2
         with:
           name: openvpn-ming=
w-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}
           path: |
@@ -131,7 +=
131,7 @@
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
Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
Gerrit-Chang=
e-Number: 2407
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--e5jfvMX64S4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2407?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by Yuriy Darnobyt</p><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">GHA:=
 Maintenance update December 2026<br><br>Contains the following renovate up=
dates:<br>- chore(deps): update dependency aws/aws-lc to v5=2E15=2E0<br>- c=
hore(deps): update dependency libressl/portable to v4=2E4=2E1<br>- chore(de=
ps): update dependency mbed-tls/mbedtls to v4=2E3=2E0<br>- chore(deps): upd=
ate github actions<br>- chore(deps): update vcpkg digest to aa51188<br><br>=
Also use latest Ubuntu runner (26=2E04) for SSLlib builds=2E<br><br>Change-=
Id: I544c4fe0fe5a903b12332c9d67370c774f35b943<br>Signed-off-by: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Yuriy Darnobyt &lt;yura=
=2Euddr@gmail=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2407<br>Message-Id: &lt;20261204175518=2E612-1-gert@greenie=2Emuc=2E=
de&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourc=
eforge=2Enet/msg42469=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt;<br>---<br>M =2Egithub/workflows/build=2Eyaml<br>M =2Egithu=
b/workflows/test-ssllib=2Eyml<br>2 files changed, 15 insertions(+), 15 dele=
tions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/07/2407/3</pre><pre style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;"><span>diff --git a/=2Egithub/workflow=
s/build=2Eyaml b/=2Egithub/workflows/build=2Eyaml</span><br><span>index 19c=
78e9=2E=2E1dc87f5 100644</span><br><span>--- a/=2Egithub/workflows/build=2E=
yaml</span><br><span>+++ b/=2Egithub/workflows/build=2Eyaml</span><br><span=
>@@ -19,7 +19,7 @@</span><br><span>         run: pre-commit run -a --show-d=
iff-on-failure || true</span><br><span>       - name: Check for changes</sp=
an><br><span>         run: git diff --output=3Dformat-changes=2Epatch</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/uploa=
d-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/upload-a=
rtifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><br><sp=
an>         with:</span><br><span>           archive: false</span><br><span=
>           path: format-changes=2Epatch</span><br><span>@@ -41,11 +41,11 @=
@</span><br><span>       VCPKG_ROOT: ${{ github=2Eworkspace }}/vcpkg</span>=
<br><span>       VCPKG_INSTALLED_DIR: ${{ github=2Eworkspace }}/vcpkg/insta=
lled</span><br><span>       VCPKG_BINARY_SOURCES: clear;default,readwrite</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-      VCPKG_GIT_COMMIT_=
ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+      VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef9=
663697914f94e2855</span><br><span>     steps:</span><br><span>       - name=
: Checkout OpenVPN</span><br><span>         uses: actions/checkout@3d3c42e5=
aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-      - uses: lukka/get-cmake@fffaaafeea488556c2c12=
dad60690008bc1caacb # v4=2E4=2E2</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3e98=
257ecdc4 # v4=2E5=2E1</span><br><span>       - name: Setup vcpkg</span><br>=
<span>         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c022a9a03bd7a427fb6=
a2 # v11=2E6</span><br><span>         with:</span><br><span>@@ -92,14 +92,1=
4 @@</span><br><span>     env:</span><br><span>       VCPKG_ROOT: ${{ githu=
b=2Eworkspace }}/vcpkg</span><br><span>       VCPKG_BINARY_SOURCES: clear;d=
efault,readwrite</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
 VCPKG_GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+      VCPKG_GIT_COMMIT_ID: aa511=
88912cc6622d21fef9663697914f94e2855</span><br><span>     steps:</span><br><=
span>       - name: Install dependencies</span><br><span>         run: sudo=
 apt update &amp;&amp; sudo apt install -y mingw-w64 unzip build-essential =
wget python3-docutils man2html-base</span><br><span>       - name: Checkout=
 OpenVPN</span><br><span>         uses: actions/checkout@3d3c42e5aac5ba8058=
25da76410c181273ba90b1 # v7=2E0=2E1</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-      - uses: lukka/get-cmake@fffaaafeea488=
556c2c12dad60690008bc1caacb # v4=2E4=2E2</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b=
9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><span>       - name: Setup vcpkg</s=
pan><br><span>         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c022a9a03bd=
7a427fb6a2 # v11=2E6</span><br><span>         with:</span><br><span>@@ -123=
,7 +123,7 @@</span><br><span>           buildPreset: mingw-${{ matrix=2Earc=
h }}</span><br><span>           buildPresetAdditionalArgs: &quot;[&#39;--co=
nfig ${{ matrix=2Ebuild }}&#39;]&quot;</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/upload-artifact@04=
3fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/upload-artifact@cf4=
30e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><br><span>        =
 with:</span><br><span>           name: openvpn-mingw-${{ matrix=2Earch }}-=
${{ matrix=2Ebuild }}</span><br><span>           path: |</span><br><span>@@=
 -131,7 +131,7 @@</span><br><span>             ${{ github=2Eworkspace }}/ou=
t/build/mingw/${{ matrix=2Earch }}/**/${{ matrix=2Ebuild }}/*=2Edll</span><=
br><span>             !${{ github=2Eworkspace }}/out/build/mingw/${{ matrix=
=2Earch }}/**/${{ matrix=2Ebuild }}/test_*=2Eexe</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/upload-a=
rtifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/upload-arti=
fact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><br><span>=
         with:</span><br><span>           name: openvpn-mingw-${{ matrix=2E=
arch }}-${{ matrix=2Ebuild }}-tests</span><br><span>           path: |</spa=
n><br><span>@@ -153,7 +153,7 @@</span><br><span>       - name: Checkout Ope=
nVPN</span><br><span>         uses: actions/checkout@3d3c42e5aac5ba805825da=
76410c181273ba90b1 # v7=2E0=2E1</span><br><span>       - name: Retrieve min=
gw unittest</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        us=
es: actions/download-artifact@3e5f45b2cfb9172054b4087a40e8e0b5a5461e7c # v8=
=2E0=2E1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        use=
s: actions/download-artifact@9000827ccba6bdab643e8b6fd33ac0654aef8333 # v8=
=2E0=2E2</span><br><span>         with:</span><br><span>           name: op=
envpn-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}-tests</span><br><spa=
n>           path: unittests</span><br><span>@@ -292,12 +292,12 @@</span><b=
r><span>       env:</span><br><span>         BUILD_CONFIGURATION: Release</=
span><br><span>         VCPKG_BINARY_SOURCES: clear;default,readwrite</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        VCPKG_GIT_COMMIT_ID=
: 8f363bdc11359ede4bc51e5eb32a2617538049c8</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        VCPKG_GIT_COMMIT_ID: aa51188912cc6622d21fef9=
663697914f94e2855</span><br><span> </span><br><span>       runs-on: windows=
-2025-vs2026</span><br><span>       steps:</span><br><span>       - uses: a=
ctions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=2E1</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: lukka/get-cma=
ke@fffaaafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+      - uses: lukka/get-cmake@a1a82167=
77d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1</span><br><span> </span><br><=
span>       - name: Install rst2html</span><br><span>         run: python -=
m pip install --upgrade pip docutils</span><br><span>@@ -336,7 +336,7 @@</s=
pan><br><span>           configurePresetAdditionalArgs: &quot;[&#39;-GVisua=
l Studio 18 2026&#39;]&quot;</span><br><span>           testPresetAdditiona=
lArgs: &quot;[&#39;--output-on-failure&#39;]&quot;</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-      - uses: actions/upload=
-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+      - uses: actions/upload-ar=
tifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2</span><br><spa=
n>         with:</span><br><span>           name: openvpn-msvc-${{ matrix=
=2Earch }}</span><br><span>           path: |</span><br><span>@@ -353,7 +35=
3,7 @@</span><br><span>       ovpnlibdesc: LibreSSL</span><br><span>       =
# versioning=3Dsemver-coerced</span><br><span>       ghrepo: libressl/porta=
ble</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      gitref: v4=
=2E3=2E2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      gitre=
f: v4=2E4=2E1</span><br><span>       libconfigure: &quot;LIBRESSL_GIT_OPTIO=
NS=3D--no-single-branch =2E/autogen=2Esh &amp;&amp; =2E/configure --prefix=
=3D$LIBPREFIX&quot;</span><br><span> </span><br><span>   openssl4:</span><b=
r><span>@@ -374,7 +374,7 @@</span><br><span>       ovpnlibdesc: mbed TLS 4=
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
 cmake --install build</span><br><span>diff --git a/=2Egithub/workflows/tes=
t-ssllib=2Eyml b/=2Egithub/workflows/test-ssllib=2Eyml</span><br><span>inde=
x 64607cf=2E=2E53878cf 100644</span><br><span>--- a/=2Egithub/workflows/tes=
t-ssllib=2Eyml</span><br><span>+++ b/=2Egithub/workflows/test-ssllib=2Eyml<=
/span><br><span>@@ -42,7 +42,7 @@</span><br><span>     strategy:</span><br>=
<span>       fail-fast: false</span><br><span>       matrix:</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-        os: [ubuntu-24=2E04]</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        os: [ubuntu-26=2E04=
]</span><br><span>         build: [normal, asan]</span><br><span>         i=
nclude:</span><br><span>           - build: asan</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Dem=
ail">change 2407</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2407?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div=
>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D=
"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> G=
errit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943 </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Number: 2407 </div>
<div style=3D"display=
:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Yuriy Darnobyt &lt;=
yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</bod=
y></html>
--e5jfvMX64S4=--


--===============1397011857972501350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1397011857972501350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1397011857972501350==--

