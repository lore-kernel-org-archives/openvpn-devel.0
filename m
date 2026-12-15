Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DA2606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HbbzLc/z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X+YId3bO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PtJzTyCq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cjBJlUs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PG3yh9hcb9YwhK5Djr+9zAdJB4E985kx5m0mPviDicA=; b=HbbzLc/zFJseBqZfHJaDZvDseO
	0BfbgeE+MC5mQb1S6m5XKWShVxgQoFzrA5Uq86j5CE1bXYg1BKpw+c+QNBioJKzw81XCABcAvaz/W
	ccpUyJx6U32+Eh6YeWpu1/43u6SOkLkQjX6BO02eSk8HpkQDZ8bno/txc9p5wW0aOLGM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdZ6c-000000006hF-40vk;
	Tue, 15 Dec 2026 20:26:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdZ6b-000000006gz-3CeK
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:26:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wrC93eIP45j5P+puyc6d/f+XkkMDKRlDc1c5QsfrhGs=; b=X+YId3bO5kDTYtv6BgD4Yas3Xx
 e6eeTALCmidpoqZGMsd+x8o+cx4bVqJOi8J4ujVQrt8vDXSxwhNCk16hOMFhyNiBCnfYY6OrjcAPJ
 Y3062btMz3I+eIxsxmT7DtB2eDNMKA+ShFilbaEZH4VuXLV3fiC9OSTl1+WTmxwOUjTM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wrC93eIP45j5P+puyc6d/f+XkkMDKRlDc1c5QsfrhGs=; b=PtJzTyCqEqwZzuE5E61NAk1p2Q
 XPKxXRgvibbLSuhutoQ2n/V9rI/vKljmlsxsE8Ft9XofbyQ3mxMKSOiwfKzEen/y1ekXHvnmHrm4D
 XHohYjSqhr95GEaxUONK/XjOv7Vpzx88LgzjOw+WiXUwiCBXUSG+VreX+nVUn7QO/xjY=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdZ6a-000000004zZ-3ohS for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 20:26:37 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so10320675e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 12:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797366390; x=1797971190; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wrC93eIP45j5P+puyc6d/f+XkkMDKRlDc1c5QsfrhGs=;
 b=cjBJlUs7rKIr5uskDdo5E9Jy827eKi78JZ0klgHAWeLnrEg1Y2bKsnNq06CSOPX63g
 jTVfRrz3Ey7S/n659snHc83e2Z3ax6QK061p/EUDxjNo3vteD4IwddP7pkeJS8Dnvl0Z
 shm9zUuGtoKFJBugCalV1lGfjZ4T7puQtrgbXka46El9ZSASs12lTyLBZpwD9L9YvN/4
 aeLsQ/HOLeBg6hLsrxz6EaOlfg+YFlafPRmn62RQ3DKrGLdovsjuJ03n3SFwCKGCVJbV
 D1HTa3eFFF8acemKnz1q9h5qReNIWoq1jxqHZF+y3AHHI2KPr+vAWA/gLXdcBw7CN9a4
 Tg5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366390; x=1797971190;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wrC93eIP45j5P+puyc6d/f+XkkMDKRlDc1c5QsfrhGs=;
 b=ytSqRPqLRqaQlj2PSiwJja1PV5aKjGLqfhLgdTJ3rxMC93ooCbVDsNQHeYr5wd6Azw
 Au8DhnCUn0JW1G9+8PZAWSYAMPTCRAfKjzMWNoPN1Wm/WiISKqkHeQkEjX7TzCAqF9Mt
 q1WRkmYHy9yPu2i00eB7gsuZC+FhjvCVve2DyaCETxQio01tTugADQ+J0oKMlIhouQaK
 bHzyPiJ9fKU7fFOXBHzpZh2iYUFlhNBv/gbCLksiMRqOk6dTD3y2AeGnwixpiGb71yYl
 vSOozbm+d/bgXVLbpXpqmwHRsqCvWjvMqCcUrPXp3SPbLlLEXbPzDjFopT6ZQkoTNS3B
 DWGA==
X-Gm-Message-State: AB4q+uE0yz17ZYurW7ccP2UQM8uQ6+OAaUVtapbin+2geLoe0cvnY/5z
 vAkZFjH6pouITUqC36h9QusRuMlUa9KlPI8EcsAvSZxNODvbzRIlvHfBtn3adKr3+cfxVTt53Qb
 XsLpX6+wss4jL+m+xNHlIgri4Vrwz+q/cVt5oH0XYVQh4rpywDVLbX7RBSv6mB3SdZ7wl
X-Gm-Gg: AZFdTZeX2l+7Muq6SFPysNN2V+xpmor/Qr1zgrGSdBN+/FtnwnL+2ouIv19VV8QBHkZ
 GB3yNEe9cG6+cUa+iUDsa/al/uPKYZ1iXk4EoSjygbv2UMBzIqMb8asfLkzrNT0Of8zelcCFam3
 C1SNYgx8OVtPWHEgJGmDgx4BW0UtSNPCKia58J9PPxlr2VwZR5m+6XPgDEETkfPy+CWBJLdgaxc
 M037ce+At615+eM/bnobhMFehzKJQGC4Y4BoSlsw3Q2lqoC67mf21waV1HzF2eknYvFMSdjswna
 oH3cJPWPUqM9cVy2E1SeYALWvrRpegQ7lI2gYyAuiH+CfHYMrl4bsy4uHVqt2C4ybtHMfsA0Bi6
 JSH1xTFtI0ZDWEAD8JY5hgu1bqmMwuG3sfupCBcL1ALjBc09Wg/tcQ8ur8fybWUwCG5TkbJD+a3
 xCrf4pS8lebucPupDjimMZ7ubn1m+aZeZ6P2MsUBXEJW1PUfLP4trtaBExAhLOSWCWcFRj8EWPb
 8O16ppjcENid4F+Y5I2/fLNH2ZcuWLXeTkFJprT9+OYth++ANEtcbJpGTvz2KEAjwtWGgvx8Qhm
 pN2cqzh9fyoVDNdQdp20grDF/YRStfF47FYAt6HSMz8r5Fm5hrZA1OzskaThQ+EdGgvDxak6o33
 AE6+H+n/cFQQcdcQ9r5/e7WI6Fv611StID5AJ+jypsRLI80ojwyEzPrPagkNpJzLmJY58MYrQ1X
 Pg8uqYIMZEEqA6g59BIndrIju5lr4k7P74lT3p/vuNMhGeXMoW3L28ULwUS7nz
X-Received: by 2002:a05:600c:474a:b0:4bc:2433:520c with SMTP id
 5b1f17b1804b1-4bd936cc65fmr2296005e9.25.1797366390202; 
 Tue, 15 Dec 2026 12:26:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9348a0basm2057265e9.2.2026.12.15.12.26.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:26:29 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 20:26:28 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 9c8b3afe3f37cb9f7195218033346dd0c65c1eb5
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bbf1f2ff0b0fe3ff8c8728d596acc566909cddca-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdZ6a-000000004zZ-3ohS
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7321374092910450004=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7321374092910450004==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Radfjtyiw+Q="; charset=UTF-8

--Radfjtyiw+Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Max =
Fillinger, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, =
R=C4=83zvan Cojocaru, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail

to look a=
t the new patch set (#3)=2E


Change subject: Check that remote-cert-ku is =
parsed correctly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

Check that remote-cert-ku is parsed correctly

If an invalid remote-ce=
rt-ku was specified in the configuration, it
could lead to OpenVPN silently=
 ignoring the option and accepting
remote certificates with any (or no) key=
 usage bits=2E Replace the sscanf
call with strtoul and verify that the val=
ue makes sense=2E

Github: OpenVPN/openvpn/issues/1172
Reported-by: Liheng =
Ji <jiliheng0123@gmail=2Ecom>
Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d2=
9c8f53d
Signed-off-by: Max Fillinger <max@max-fillinger=2Enet>
---
M src/op=
envpn/options=2Ec
1 file changed, 9 insertions(+), 1 deletion(-)


  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/16/2416/3

diff =
--git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 05583c6=2E=
=2E9478e6f 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=
=2Ec
@@ -7399,7 +7399,15 @@
         size_t j;
         for (j =3D 1; j < M=
AX_PARMS && p[j] !=3D NULL; ++j)
         {
-            sscanf(p[j], "%x",=
 &(options->remote_cert_ku[j - 1]));
+            char *endptr =3D NULL;
+ =
           unsigned long val =3D strtoul(p[j], &endptr, 16);
+
+           =
 /* The value should be one byte in hexadecimal=2E */
+            if (val =
<=3D 0 || val > 255 || *endptr !=3D '\0')
+            {
+                m=
sg(msglevel, "Invalid remote-cert-ku: \"%s\"", p[j]);
+            }
+     =
       options->remote_cert_ku[j - 1] =3D (unsigned int)val;
         }
   =
      if (j =3D=3D 1)
         {

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2416?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-N=
umber: 2416
Gerrit-PatchSet: 3
Gerrit-Owner: Max Fillinger <max@max-filling=
er=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openv=
pn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@ma=
x-fillinger=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--Radfjtyiw+Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Max Fillinger, R=C4=
=83zvan Cojocaru=2E </p>
<p>Max Fillinger <strong>uploaded patch set #3</st=
rong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2416?usp=3Demail">View Change</a></p><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">Check that re=
mote-cert-ku is parsed correctly<br><br>If an invalid remote-cert-ku was sp=
ecified in the configuration, it<br>could lead to OpenVPN silently ignoring=
 the option and accepting<br>remote certificates with any (or no) key usage=
 bits=2E Replace the sscanf<br>call with strtoul and verify that the value =
makes sense=2E<br><br>Github: OpenVPN/openvpn/issues/1172<br>Reported-by: L=
iheng Ji &lt;jiliheng0123@gmail=2Ecom&gt;<br>Change-Id: Ia780b2e1d33d72fe2f=
f38bca6561198d29c8f53d<br>Signed-off-by: Max Fillinger &lt;max@max-fillinge=
r=2Enet&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 file changed, 9 insert=
ions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eo=
penvpn=2Enet:29418/openvpn refs/changes/16/2416/3</pre><pre style=3D"font-f=
amily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/=
openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 05583c6=
=2E=2E9478e6f 100644</span><br><span>--- a/src/openvpn/options=2Ec</span><b=
r><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -7399,7 +7399,15 @=
@</span><br><span>         size_t j;</span><br><span>         for (j =3D 1;=
 j &lt; MAX_PARMS &amp;&amp; p[j] !=3D NULL; ++j)</span><br><span>         =
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            sscanf(p=
[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_ku[j - 1]));</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            char *endptr =3D NU=
LL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            unsi=
gned long val =3D strtoul(p[j], &amp;endptr, 16);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            /* The value should be one byte in hexadecimal=2E */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (val=
 &lt;=3D 0 || val &gt; 255 || *endptr !=3D &#39;\0&#39;)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                msg(msglevel, &quot;Invalid =
remote-cert-ku: \&quot;%s\&quot;&quot;, p[j]);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            options-&gt;remote_cert_ku[j - 1] =3D (uns=
igned int)val;</span><br><span>         }</span><br><span>         if (j =
=3D=3D 1)</span><br><span>         {</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change =
2416</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2416 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fill=
inger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@licht=
enheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Max Fillinger &=
lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Li=
chtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--Radfjtyiw+Q=--


--===============7321374092910450004==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7321374092910450004==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7321374092910450004==--

