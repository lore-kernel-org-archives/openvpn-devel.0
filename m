Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBE3606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Uwp7ZxMX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VtqbjOBk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WtRzsdLq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eieEl4kP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FMoRmfe31zZLSrP9Jdll22M0Kho63LKkD1kUD/l4iAA=; b=Uwp7ZxMXhEYpETrN+iIgMiK+C6
	7XRmwJEFKYnUVqXUjnQfpGPsH1ttdpo5qSELdH9/qUDimWLF0FvzEso70CubskeNOJ+qvQsmAnh6l
	1EeaLxxJUyKLtQ8rk2OXYzgPSmk+c0UtGkwvIR4NUJT1U//QVXSgWyH0mt+smUTOnKZ8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZU4Y-000000001j3-0gHb;
	Fri, 04 Dec 2026 14:15:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZU4M-000000001i9-43Ws
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:15:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CPRrA7wI4TeIcNCWLIE8GpsHxFEYhjse8Tu9eoEkwhM=; b=VtqbjOBklgaKZrPNJ/KXE5EaLn
 cKIYqsnttezxtGCJj545UQn/GQxhClTUyMr4rHX9MQBG+Tc7HE+gyJNAZk99oCBoSgIggksXAPauX
 F1iQ57F1tePFqhLjrG/EterFkMUYsl0jUAqYoFeZWGu2BnE//VguXu70yZsf/pR5vkqI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CPRrA7wI4TeIcNCWLIE8GpsHxFEYhjse8Tu9eoEkwhM=; b=WtRzsdLqihBMpBlZghBILaoCHe
 kB0Bfaby6rqrT3il4yiuSPwgzp9xntWYXzOrgAo2mF9JWWynrHcH/aBnDHMbGwIM7UMIHyKoBIQSz
 brcoqm8wM81QBb1/6FnPi4NHyPJjDm9WcwhwPVBpumjjbdeajOxrvHj4NFk54tPcbipI=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZU4D-000000002EZ-3w43 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:15:19 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so7651255e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796393711; x=1796998511; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CPRrA7wI4TeIcNCWLIE8GpsHxFEYhjse8Tu9eoEkwhM=;
 b=eieEl4kPuniPDYCjAIaHnFWUHJsx//KFyD3k/H/HhmdC8e4B79Ngw1mFPURb9eKb6u
 /w8tIFwzQ1i5xrDD5MgnOS+QSyoLLN0rwlb9iR7Vbvo6yHHi1UBbz1UfMyf5S6dy40Tw
 zN+6o1EuMHZTfvJ5uwdB3q1QbfL5FsmYpE7SmK0TyZtmCKIvBS+0fQYUj3YbPKxsKafz
 rx5xaQjzTwt9uixeQ+oY2ykzkPGs9GyTOVLQZa0pXqvjFk7jiRsYnjwnrPY+FLbNubFs
 iwmeGEqCKmrNs+utLfgZ2VQmuWNZRMkiGzdhHL7QbghX1JtV44P7dY+305jMNgYQDvOe
 eTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796393711; x=1796998511;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CPRrA7wI4TeIcNCWLIE8GpsHxFEYhjse8Tu9eoEkwhM=;
 b=05Pc5tE0/tog81OUKRyLKWBLgAAzSe/bZF+e4AYWOQTgJFtrxRcakEe46DHm3lt1r8
 1m3NtyZOiDINaJdAxVxbeoZZySFYCIIUc8DlEtPI19tnGrTWKC5DoQKrN9ZpupJNJxki
 PZd9scHupdZCTb5H107xlwZftxdLAgXbc7S7xj1B3D7kMYE9HeHPSvE10DOakFbXCRhW
 ssvnkeUC7vnjY5pbMLKMIriOUQJ9daJRU0yVPSWt4lkvD2sR0PvM+gftcxqdFd6X7RR5
 PQbe9bJIsSxnQHrjQ5Sezb7da/W7vnk9vXTVOn3lstDaWRhdCxZRqwxxbsXxQ+wruoUZ
 V8HQ==
X-Gm-Message-State: APuU4Z/8ml26Y2qpTdRUY3tWo0WEtdKnTSHN9bJaUzPMUhYjCoJAPOxF
 7zzNa2mGp0uZSZ4ahk4/lct9v2oh2/4MYj9HdulCvGHnmKWqnkFwTtIIAwFx6QvD9mX9C9tFcSp
 Qm2JeZtmZ+Up1TDkRcZrduTdv5gFK4lpUSsdKu6TY3ULeZH7v/q06zQ3z4DHOckpRWmiY
X-Gm-Gg: AZFdTZdQRhq4SYHKTUMBP1AMLo3WvVjX/lCXIyhkfJcXuW+yhDs8iAG0UCau+I+GqvV
 ssei4eKy3CGVf3xEodjuM4GBaiy5mxgn8Yi0MnXBkPBsrgk1SYbS7VTjSC1QjB2uAoPka/QthFq
 f2/N5/rMT5sa9yD9GX8VzoEP5j2JsXrBHmPdMj/Y90OXMvL6cEpS46Kwz76yYQ89MK3BEsYrUs3
 WsCKT2u0hfl2/Pny0BefYSF3VY4qQyDuOftprQvPyyGP9Q3mXy7bpsjJ0BsY4xfylHjFcKMnzm4
 tZ6BdQg6gBVuYbrSGU2/Z+3g475SXNXDUSKVEBHwFL0e3yUQXCRCGjwkHBUIkPC8o20VA3qGxyB
 caInvLPf37TFxAoqtjdfrQoi9405EWQg0jq+mMj5i6sbiZI+x1wTVD6D4PAFV7f2UW/hOm5o5jC
 O7+Z83QE/JRDZ6APDLFeoYsu44as60f3xSpJsWPbWTx15VstE9IzkER4eEKuEh6fNDJSaoZVcZS
 JP3mFJwPAzsdiAufQkbP8rIb9Xr7xeWERWvbn7F/WGgk3G7O43uL5nKVs8CgmgHU8lYHnJUz+XX
 byKanHIpcjjCd2i0T9bTUrfNvtmfNZyen98UAAwQuj6dc1d0q/raGQMu6PqtkEPiuUTPZc30rtE
 AdPRemUGr9WHxhHLfGqRvtiSt9mKt1o9AqXyQgA1POiEEMyR019seHwDsgl9fCb+7PCMomYfxbX
 NoFtqtkie7lCF1fw==
X-Received: by 2002:a05:600c:670e:b0:4bb:e7b4:31e5 with SMTP id
 5b1f17b1804b1-4bbeb877134mr37875175e9.9.1796393710058; 
 Fri, 04 Dec 2026 06:15:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeeef5176sm24608085e9.0.2026.12.04.06.15.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:15:09 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:15:08 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
X-Gerrit-Change-Number: 2407
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2407?usp=email>
X-Gerrit-Commit: e902a98154c2f580f4156b515276b53289832b08
In-Reply-To: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
References: <gerrit.1796317239000.I544c4fe0fe5a903b12332c9d67370c774f35b943@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzE3MjM5MDAwLkk1NDRjNGZlMGZlNWE5MDNiMTIzMzJjOWQ2NzM3MGM3NzRmMzViOTQzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <36ec205fe861497be0c4400750c1f10f42203da0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZU4D-000000002EZ-3w43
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
Content-Type: multipart/mixed; boundary="===============5656600800729559267=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5656600800729559267==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CaYPGxlXCsc="; charset=UTF-8

--CaYPGxlXCsc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2407?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: GHA: Maintenance update December 2026
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

GHA: Maintenance update D=
ecember 2026

Contains the following renovate updates:
- chore(deps): updat=
e dependency aws/aws-lc to v5=2E15=2E0
- chore(deps): update dependency lib=
ressl/portable to v4=2E4=2E1
- chore(deps): update dependency mbed-tls/mbed=
tls to v4=2E3=2E0
- chore(deps): update github actions
- chore(deps): updat=
e vcpkg digest to aa51188

Also use latest Ubuntu runner (26=2E04) for SSLl=
ib builds=2E

Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943
Signed-o=
ff-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M =2Egithub/workflow=
s/build=2Eyaml
M =2Egithub/workflows/test-ssllib=2Eyml
2 files changed, 15 =
insertions(+), 15 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/07/2407/2

diff --git a/=2Egithub/workflows/build=
=2Eyaml b/=2Egithub/workflows/build=2Eyaml
index 19c78e9=2E=2E1dc87f5 10064=
4
--- a/=2Egithub/workflows/build=2Eyaml
+++ b/=2Egithub/workflows/build=2E=
yaml
@@ -19,7 +19,7 @@
         run: pre-commit run -a --show-diff-on-failu=
re || true
       - name: Check for changes
         run: git diff --output=
=3Dformat-changes=2Epatch
-      - uses: actions/upload-artifact@043fb46d1a=
93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1
+      - uses: actions/upload-a=
rtifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2
         with=
:
           archive: false
           path: format-changes=2Epatch
@@ -41,=
11 +41,11 @@
       VCPKG_ROOT: ${{ github=2Eworkspace }}/vcpkg
       VCPK=
G_INSTALLED_DIR: ${{ github=2Eworkspace }}/vcpkg/installed
       VCPKG_BIN=
ARY_SOURCES: clear;default,readwrite
-      VCPKG_GIT_COMMIT_ID: 8f363bdc11=
359ede4bc51e5eb32a2617538049c8
+      VCPKG_GIT_COMMIT_ID: aa51188912cc6622=
d21fef9663697914f94e2855
     steps:
       - name: Checkout OpenVPN
      =
   uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7=2E0=
=2E1
-      - uses: lukka/get-cmake@fffaaafeea488556c2c12dad60690008bc1caac=
b # v4=2E4=2E2
+      - uses: lukka/get-cmake@a1a8216777d3cbbf5602c73b9ddd3=
e98257ecdc4 # v4=2E5=2E1
       - name: Setup vcpkg
         uses: lukka/ru=
n-vcpkg@b1a0dd252f06b9e25b3c022a9a03bd7a427fb6a2 # v11=2E6
         with:
@=
@ -92,14 +92,14 @@
     env:
       VCPKG_ROOT: ${{ github=2Eworkspace }}/v=
cpkg
       VCPKG_BINARY_SOURCES: clear;default,readwrite
-      VCPKG_GIT_=
COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8
+      VCPKG_GIT_COMMIT=
_ID: aa51188912cc6622d21fef9663697914f94e2855
     steps:
       - name: In=
stall dependencies
         run: sudo apt update && sudo apt install -y min=
gw-w64 unzip build-essential wget python3-docutils man2html-base
       - n=
ame: Checkout OpenVPN
         uses: actions/checkout@3d3c42e5aac5ba805825d=
a76410c181273ba90b1 # v7=2E0=2E1
 
-      - uses: lukka/get-cmake@fffaaafee=
a488556c2c12dad60690008bc1caacb # v4=2E4=2E2
+      - uses: lukka/get-cmake=
@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1
       - name: Setup=
 vcpkg
         uses: lukka/run-vcpkg@b1a0dd252f06b9e25b3c022a9a03bd7a427fb=
6a2 # v11=2E6
         with:
@@ -123,7 +123,7 @@
           buildPreset: mi=
ngw-${{ matrix=2Earch }}
           buildPresetAdditionalArgs: "['--config =
${{ matrix=2Ebuild }}']"
 
-      - uses: actions/upload-artifact@043fb46d1=
a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1
+      - uses: actions/upload-=
artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2
         wit=
h:
           name: openvpn-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }=
}
           path: |
@@ -131,7 +131,7 @@
             ${{ github=2Eworkspac=
e }}/out/build/mingw/${{ matrix=2Earch }}/**/${{ matrix=2Ebuild }}/*=2Edll
=
             !${{ github=2Eworkspace }}/out/build/mingw/${{ matrix=2Earch }=
}/**/${{ matrix=2Ebuild }}/test_*=2Eexe
 
-      - uses: actions/upload-art=
ifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7=2E0=2E1
+      - uses: =
actions/upload-artifact@cf430e030ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=
=2E2
         with:
           name: openvpn-mingw-${{ matrix=2Earch }}-${{=
 matrix=2Ebuild }}-tests
           path: |
@@ -153,7 +153,7 @@
       - na=
me: Checkout OpenVPN
         uses: actions/checkout@3d3c42e5aac5ba805825da=
76410c181273ba90b1 # v7=2E0=2E1
       - name: Retrieve mingw unittest
-   =
     uses: actions/download-artifact@3e5f45b2cfb9172054b4087a40e8e0b5a5461e=
7c # v8=2E0=2E1
+        uses: actions/download-artifact@9000827ccba6bdab64=
3e8b6fd33ac0654aef8333 # v8=2E0=2E2
         with:
           name: openvpn=
-mingw-${{ matrix=2Earch }}-${{ matrix=2Ebuild }}-tests
           path: un=
ittests
@@ -292,12 +292,12 @@
       env:
         BUILD_CONFIGURATION: Rel=
ease
         VCPKG_BINARY_SOURCES: clear;default,readwrite
-        VCPKG_=
GIT_COMMIT_ID: 8f363bdc11359ede4bc51e5eb32a2617538049c8
+        VCPKG_GIT_=
COMMIT_ID: aa51188912cc6622d21fef9663697914f94e2855
 
       runs-on: windo=
ws-2025-vs2026
       steps:
       - uses: actions/checkout@3d3c42e5aac5ba=
805825da76410c181273ba90b1 # v7=2E0=2E1
-      - uses: lukka/get-cmake@fffa=
aafeea488556c2c12dad60690008bc1caacb # v4=2E4=2E2
+      - uses: lukka/get-=
cmake@a1a8216777d3cbbf5602c73b9ddd3e98257ecdc4 # v4=2E5=2E1
 
       - name=
: Install rst2html
         run: python -m pip install --upgrade pip docuti=
ls
@@ -336,7 +336,7 @@
           configurePresetAdditionalArgs: "['-GVisua=
l Studio 18 2026']"
           testPresetAdditionalArgs: "['--output-on-fai=
lure']"
 
-      - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c=
64a875d1fc6a0a # v7=2E0=2E1
+      - uses: actions/upload-artifact@cf430e03=
0ddbb5b0abf93d22962f4752f3646cd9 # v7=2E0=2E2
         with:
           nam=
e: openvpn-msvc-${{ matrix=2Earch }}
           path: |
@@ -353,7 +353,7 @@=

       ovpnlibdesc: LibreSSL
       # versioning=3Dsemver-coerced
       g=
hrepo: libressl/portable
-      gitref: v4=2E3=2E2
+      gitref: v4=2E4=2E=
1
       libconfigure: "LIBRESSL_GIT_OPTIONS=3D--no-single-branch =2E/autog=
en=2Esh && =2E/configure --prefix=3D$LIBPREFIX"
 
   openssl4:
@@ -374,7 +3=
74,7 @@
       ovpnlibdesc: mbed TLS 4=2E
       # versioning=3Dsemver-coer=
ced
       ghrepo: Mbed-TLS/mbedtls
-      gitref: v4=2E2=2E0
+      gitref=
: v4=2E3=2E0
       libconfigure: cmake -B build -DCMAKE_INSTALL_PREFIX=3D$=
LIBPREFIX
       libmake: cmake --build build
       libinstall: sudo cmake=
 --install build
@@ -387,7 +387,7 @@
       ovpnlibdesc: AWS-LC
       # ve=
rsioning=3Dsemver-coerced
       ghrepo: aws/aws-lc
-      gitref: v5=2E9=
=2E0
+      gitref: v5=2E15=2E0
       libconfigure: cmake -B build -GNinja=
 -DCMAKE_BUILD_TYPE=3DRelease -DCMAKE_INSTALL_PREFIX=3D"$LIBPREFIX" -DBUILD=
_SHARED_LIBS=3D1
       libmake: cmake --build build
       libinstall: sud=
o cmake --install build
diff --git a/=2Egithub/workflows/test-ssllib=2Eyml =
b/=2Egithub/workflows/test-ssllib=2Eyml
index 64607cf=2E=2E53878cf 100644
-=
-- a/=2Egithub/workflows/test-ssllib=2Eyml
+++ b/=2Egithub/workflows/test-s=
sllib=2Eyml
@@ -42,7 +42,7 @@
     strategy:
       fail-fast: false
      =
 matrix:
-        os: [ubuntu-24=2E04]
+        os: [ubuntu-26=2E04]
      =
   build: [normal, asan]
         include:
           - build: asan

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I544c4fe0fe5a903b12332=
c9d67370c774f35b943
Gerrit-Change-Number: 2407
Gerrit-PatchSet: 2
Gerrit-Ow=
ner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>

--CaYPGxlXCsc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld <strong>upl=
oaded patch set #2</strong> to this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2407?usp=3Demail">View Change</a></p><pre cl=
ass=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;">GHA: Maintenance update December 2026<br><br>Contains the following =
renovate updates:<br>- chore(deps): update dependency aws/aws-lc to v5=2E15=
=2E0<br>- chore(deps): update dependency libressl/portable to v4=2E4=2E1<br=
>- chore(deps): update dependency mbed-tls/mbedtls to v4=2E3=2E0<br>- chore=
(deps): update github actions<br>- chore(deps): update vcpkg digest to aa51=
188<br><br>Also use latest Ubuntu runner (26=2E04) for SSLlib builds=2E<br>=
<br>Change-Id: I544c4fe0fe5a903b12332c9d67370c774f35b943<br>Signed-off-by: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M =2Egithub/wor=
kflows/build=2Eyaml<br>M =2Egithub/workflows/test-ssllib=2Eyml<br>2 files c=
hanged, 15 insertions(+), 15 deletions(-)<br><br></pre><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/07/2407/2</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/=2Egithub/workflows/build=2Eyaml b/=2Egithub/workflows/build=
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
ssageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I544c4fe0fe5a903b12332c9d67370=
c774f35b943 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2407 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D=
"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>

</body></html>
--CaYPGxlXCsc=--


--===============5656600800729559267==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5656600800729559267==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5656600800729559267==--

