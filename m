Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8281606A33D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bQM1kCKT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HGpHf+bu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JR84ekRG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VbXX4piy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YN/JTu+hSJgbf/f/qL6ndO1jj1JxTkH5RxqlXWkPFTo=; b=bQM1kCKTwiQaZI4LJlG8oeaw6y
	I0LyT6LKX90hqZp/JhSuvchvvZZurDZkmtrhBaD+TUUCI8SiNsq+mSlGVTAW0nf16Hx/NWz9e1+NA
	Y0WNrRzabokvnJ1U85fTIAREidu2dV64fVuGhTuoNHAhC7082I9ZFVr6URGKYfGc7QPY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeTsP-000000006Ls-1aur;
	Fri, 18 Dec 2026 09:03:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeTsN-000000006Ky-0Ilb
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:03:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9rDYQNuHfP1YnU5cf/+jIDa7nj7Fii209n5zxOrWl0s=; b=HGpHf+buiE1v4eV/USwpwOw/ua
 Ek1pBNI48rTbTYP5qdNJ8fLtyAb8YsyzIEwLo5cbWTHeF+VfZTMoC6V3iQ2gM9HmWBec+EuhU/n2p
 0IksI1Ghss31F9JC4uJ97IcokbVi4h07LC5KJHBUff1SYeaP8hMcVZRpToDziUPuSYyc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9rDYQNuHfP1YnU5cf/+jIDa7nj7Fii209n5zxOrWl0s=; b=JR84ekRG9lARSVJS6yNEEwQ0Jo
 lG6DqdFdw0livYSIZXunsBXHkoUVhxXdql2kjboGDPd7NMqAK03SahexCtnBpq5rV2sJ7QaYN4+Fd
 PGDm+kkaQThaWkYecEDEMOiIo+cY7wPCxsvrHpdaqwRLJL7jstUz+cLcOkbGzbgZkthU=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeTsK-000000000WP-1DGw for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 09:03:42 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ec2361c706so979982f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 01:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797584614; x=1798189414; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9rDYQNuHfP1YnU5cf/+jIDa7nj7Fii209n5zxOrWl0s=;
 b=VbXX4piyrrqX/Mrib3UR/H4CRHb4n20PyRnAw348fe3iGGvIDfoZ/21kajBW8xoyEt
 kWYc+k/v5ZL7o8NWhveYZUqxttFgBKTZo2jbT+/hAl8xuCOlECuXahMyUuKjm+q0JGNU
 4+RzElDayqw29jVNULEIaBxoT3/vLF2zLeyYNEqNxBLkjhz4vjMBD7xakDD7pcsavjoq
 4/HANmDW/0Th6cQAhyQrJdlq0efwn4oeoKNARvBm6ydInXJLOdqPFwzEDMP2wBx2/sTq
 T7YrVLJCfeblcYxHg2a5plQwN1vedj6fsdNKI0tFSOxmiXvHiMh7YVVqazjqflgbQN0O
 Ou3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584614; x=1798189414;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9rDYQNuHfP1YnU5cf/+jIDa7nj7Fii209n5zxOrWl0s=;
 b=0cbu63qvSbl9Z1/9qPs7xM7uYhTQ0ZN/AfxiIXjQG5tR/QamC//jhNh58NBsJ+pzbw
 9ISBkgcpelX6Ts9yIp7dhW1oyF6eKPrz3BMmcfyWXQbl7X8bn0B8vZverbkOf8pvT5cU
 p9C02UPyl/uz044K9jyN1gEchkhPEGw4nu+8frd5+OsN9tuADLMsv/0/iEiwTtEFkQ9j
 UnKQW67vjyvPSKytS/3ykAA/kFVIH/ehvCNeGdyOMvmWjp6eM3QtEBg2eCCNA28yO8h4
 6UsGnkgYPw/gmiuhPvRFo4zED7zhWh1/OXXtooZ42Pcx/SWgk3n4YVPpm2xYVGt/XuGR
 ikVg==
X-Gm-Message-State: AB4q+uGeoF93R9epo6hoF3HkBXcLJ4x9O+sTEtmcBbuvI9PMJLvnDDTj
 nzOaKb5JBTiqBbZDyMljvRsQvRfHv8v7klYRDVaHwmoO9Ef25vUp5eWE55CjTvBFaFtlGnhhwKe
 iyDyI3UqBRdgzGDMwRoqdAJ1a7LuFff8YdHrmNla5Oca5N6h1XL7BZ7/WmJNRpLLA8smt
X-Gm-Gg: AZFdTZdyTMjcK7iDTMJuZ4vtb4IqAHSOeXfc5OLpdsGQl/bY5M3TcCRu9fdSFzm8zpo
 AwHTCFtJ/3gwiZk6rRT87Q/YR2Vhb3yDPboJHw+hYMZE19nVoCCb9lVNQAgew/YeUKEQK3v20cz
 ROfbhUMAN0QGb0kdT/rTv5UhLh+FWyk2crSHKiEFy6l/qge9bbqXMU9lb8CyNeCbtSJl0z4xghm
 iCMY+45GO63uoMvMkcAa1BNZToJzNWY+oOZ45BOAfNL4kJE3nKsXde6y4SoR7edwcME6c6oocM7
 htUXQAqsxkTslG8BIALzx+doO5mS0gTz58PN24TrHUkYKw5cMArPqyNWEk0m5yrhL/dQEqH708N
 H++AOQhqvi0fBHQcOeDO2CzRKdgxWHfWPnHy4HfX8/QlJ7pHHbEZSLOTuIUV6InlgE9TxLcRIh2
 nmMmVJrpWvmvrknSota25c23JqGA3kwYte2WbxPdEVZHqk6q0nijRduxqBgUJ4NWjIPsRC3BCFH
 hVL+dk6cRfXSMT509DjOv14R5CU1mHhRkU5l/YENxOtyD2J0NIMUNXD6lLRgAbPeBmIBWU7KAqM
 nHugCpf3e4oPWjwrs5WHdv9J8KJCIdvyI9ePZkY/OhkBFInv//UnPcWI9zcBKFKjM7lUoEMLzd3
 3AmJ8MfwjRX85ubIAnYU9AZyd0S32oPh7Ps2a31/O2EOh8D6PCs3ycBKMEiNv3Rvt+fFDNWmgKj
 /KP+LUhkHhvbqVEOgG2waQwOxYtUvqtDcHPSs7sg==
X-Received: by 2002:a05:600c:a295:b0:4bd:867b:6940 with SMTP id
 5b1f17b1804b1-4bd9e0fdd70mr63954335e9.12.1797584613465; 
 Fri, 18 Dec 2026 01:03:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ebb679bb54sm11838146f8f.49.2026.12.18.01.03.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:03:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 09:03:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
X-Gerrit-Change-Number: 2432
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2432?usp=email>
X-Gerrit-Commit: 2b3fe7fb07d9161dc01f82423315060de2e5a60f
In-Reply-To: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
References: <gerrit.1797356194000.I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzU2MTk0MDAwLkk2MmJiZmM3NDlmZTNmY2M4YzEzOTljOWU0ZWZjYmMxNmIwNzA4MmFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1083b1e77828da45f0b9c7c8867e12f59638e134-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeTsK-000000000WP-1DGw
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpn: Avoid sign
 conversion warnings in wmain()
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
Content-Type: multipart/mixed; boundary="===============8148178647095049804=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8148178647095049804==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ghzhf0DNYA4="; charset=UTF-8

--ghzhf0DNYA4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
432?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: openvpn: Avoid sign =
conversion warnings in wmain()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E

openvpn: Avoid sign conversion warnings in wmain()

Not=
hing to be done but casting here=2E But add some
error handling which was w=
eirdly missing=2E

Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa
Sig=
ned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2432
Message-Id: <20261215201211=2E9328-1-gert@greenie=2Emuc=2Ed=
e>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261215201211=2E9328-1-g=
ert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede=
>
---
M src/openvpn/openvpn=2Ec
1 file changed, 10 insertions(+), 18 deleti=
ons(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes=
/32/2432/2

diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvpn=2Ec
=
index d9a7c85=2E=2E94da727 100644
--- a/src/openvpn/openvpn=2Ec
+++ b/src/o=
penvpn/openvpn=2Ec
@@ -352,17 +352,10 @@
 
 #ifdef _WIN32
 
-#if defined(__=
GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
-#pragma GCC dia=
gnostic ignored "-Wsign-conversion"
-#endif
-
 int
 wmain(int argc, wchar_t=
 *wargv[])
 {
     char **argv;
-    int ret;
-    int i;
 
     /* Initial=
ize the message output, so that msg() can be used below */
     error_reset=
();
@@ -393,23 +386,26 @@
         return 1;
     }
 
-    if ((argv =3D ca=
lloc(argc + 1, sizeof(char *))) =3D=3D NULL)
+    if ((argv =3D calloc((siz=
e_t)argc + 1, sizeof(char *))) =3D=3D NULL)
     {
         LocalFree(wargv=
);
         return 1;
     }
 
-    for (i =3D 0; i < argc; i++)
+    for (=
int i =3D 0; i < argc; i++)
     {
-        int n =3D WideCharToMultiByte(C=
P_UTF8, 0, wargv[i], -1, NULL, 0, NULL, NULL);
-        argv[i] =3D malloc(=
n);
-        WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], n, NULL=
, NULL);
+        int size =3D WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1=
, NULL, 0, NULL, NULL);
+        argv[i] =3D malloc((size_t)size);
+       =
 if (!WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, argv[i], size, NULL, NU=
LL))
+        {
+            msg(M_FATAL | M_ERRNO, "Failed to convert comm=
and line to UTF-8=2E");
+        }
     }
     LocalFree(wargv);
 
-    ret=
 =3D openvpn_main(argc, argv);
+    int ret =3D openvpn_main(argc, argv);
 =

-    for (i =3D 0; i < argc; i++)
+    for (int i =3D 0; i < argc; i++)
  =
   {
         free(argv[i]);
     }
@@ -418,10 +414,6 @@
     return ret;
 =
}
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic po=
p
-#endif
-
 #else  /* ifdef _WIN32 */
 int
 main(int argc, char *argv[])

=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I62bbfc749fe3fc=
c8c1399c9e4efcbc16b07082aa
Gerrit-Change-Number: 2432
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--ghzhf0DNYA4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2432?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">openvpn: Avoid sign conversion warnings in wmain()<br><br>Nothing to be=
 done but casting here=2E But add some<br>error handling which was weirdly =
missing=2E<br><br>Change-Id: I62bbfc749fe3fcc8c1399c9e4efcbc16b07082aa<br>S=
igned-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by=
: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2432<br>Message-Id: &lt;20261215201211=2E932=
8-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn=
-devel/20261215201211=2E9328-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/openvpn=
=2Ec<br>1 file changed, 10 insertions(+), 18 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
32/2432/2</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/src/openvpn/openvpn=2Ec b/src/openvpn/openvp=
n=2Ec</span><br><span>index d9a7c85=2E=2E94da727 100644</span><br><span>---=
 a/src/openvpn/openvpn=2Ec</span><br><span>+++ b/src/openvpn/openvpn=2Ec</s=
pan><br><span>@@ -352,17 +352,10 @@</span><br><span> </span><br><span> #ifd=
ef _WIN32</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsi=
gn-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#e=
ndif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
 int</span><br><span> wmain(int argc, wchar_t *wargv[])</span><br><span> {<=
/span><br><span>     char **argv;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    int ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    int i;</span><br><span> </span><br><span>     /* Initialize the mess=
age output, so that msg() can be used below */</span><br><span>     error_r=
eset();</span><br><span>@@ -393,23 +386,26 @@</span><br><span>         retu=
rn 1;</span><br><span>     }</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    if ((argv =3D calloc(argc + 1, sizeof(char *))=
) =3D=3D NULL)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    i=
f ((argv =3D calloc((size_t)argc + 1, sizeof(char *))) =3D=3D NULL)</span><=
br><span>     {</span><br><span>         LocalFree(wargv);</span><br><span>=
         return 1;</span><br><span>     }</span><br><span> </span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-    for (i =3D 0; i &lt; argc; i++)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0;=
 i &lt; argc; i++)</span><br><span>     {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        int n =3D WideCharToMultiByte(CP_UTF8, 0, wargv=
[i], -1, NULL, 0, NULL, NULL);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        argv[i] =3D malloc(n);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, arg=
v[i], n, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        int size =3D WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1, NULL, =
0, NULL, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    argv[i] =3D malloc((size_t)size);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (!WideCharToMultiByte(CP_UTF8, 0, wargv[i], -1=
, argv[i], size, NULL, NULL))</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            msg(M_FATAL | M_ERRNO, &quot;Failed to convert command line to =
UTF-8=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     }</span><br><span>     }</span><br><span>     LocalFree(wargv);</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret =
=3D openvpn_main(argc, argv);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    int ret =3D openvpn_main(argc, argv);</span><br><span> </span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-    for (i =3D 0; i &lt; ar=
gc; i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (in=
t i =3D 0; i &lt; argc; i++)</span><br><span>     {</span><br><span>       =
  free(argv[i]);</span><br><span>     }</span><br><span>@@ -418,10 +414,6 @=
@</span><br><span>     return ret;</span><br><span> }</span><br><span> </sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || =
defined(__clang__)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pr=
agma GCC diagnostic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> #else  /* ifdef _WIN32 */</span><br><span> int</span><br><span> main(i=
nt argc, char *argv[])</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail">change 2432</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2432?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I62bbfc74=
9fe3fcc8c1399c9e4efcbc16b07082aa </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2432 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--ghzhf0DNYA4=--


--===============8148178647095049804==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8148178647095049804==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8148178647095049804==--

