Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89896606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Lh5lDZgE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bzoGRiVn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hvw8AERt;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Wtyc5wif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=AWf0E0IYjJuiqzbJqKCOHYK5dOdM9Y9ga8hcEsCYwJA=; b=Lh5lDZgETG7R0MdL7gsCxpZ5Uu
	OtpxLEI0a3lgq3rRidf2eaUHPrCmM5xT4T9anOi2xC3ACJIef+bJrIDo0tfiYYprIt5xx812blMey
	A1CpWySf2jXa+6JPvJp1F+vVlCr4rdH5SVOBtr1JBkjQCuR0iwM1a+lYDCuy8JaiSW5w=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY4uE-000000001oc-3AcQ;
	Mon, 30 Nov 2026 17:11:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY4uA-000000001oT-0vYq
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O2YGRAozTVPhKu8253iu06T3rsTQR0Pnnl0y43pBOK8=; b=bzoGRiVnSaEkFYACbw3VCRUOdX
 6HtEngyz0vcKHlVsvk07xK7mjeSQyukveJQlqXhErWtRgUGQSaVCCW5v1ZzpkUvJ0405mk08FrXMp
 xoyfqyhTP3RGXqTQp/S3XgSwHJk5jDF6ggmQLe5JpuxrbBfpjzadeB5qiWtr7pcA0dhQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=O2YGRAozTVPhKu8253iu06T3rsTQR0Pnnl0y43pBOK8=; b=hvw8AERt1R4FxXiypeeI20xjCN
 H8EyvmwXxjI69iocueubOiQhwZGStsbX32TqISkEpWnasz3orKmUxvj9C1vNNh3ZC8ZbxWdn0hv1Z
 KIOsvKbbAse2gct2nTUDXk5y6m2Fu75Dm7V1WNEMYm9281utiHXvMSCAFRR7ZqAO1C1E=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY4u8-0000000057N-46yA for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 17:11:06 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a358881793so5714161f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796058658; x=1796663458; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=O2YGRAozTVPhKu8253iu06T3rsTQR0Pnnl0y43pBOK8=;
 b=Wtyc5wifWvSdvrUx+9DmlJ1WcGkZv49TP6ThmjlWiHhWSoS8o+dV9sgmodPPsS+7cl
 dlpYFv6mP9GUvKfhbCvk03WebkhKpfpyTYO1jjOSJtzelpL5KJgBs9L2lImTVLpkfoiX
 jHO/3hEsWRSf7ENJnyYSvUNelb7qiOWy9a9gKQ/E6LUOR0KkKq2WWTk6MdUFshdA4vxY
 ybrilVLT4VMqq7k17B8ZQ1aFfsIFYappYPf4u5JSW7URlLQTua7aLKPq7owgKV6I0wGF
 XsdKOaVLypQxXYVMigmKC9D2xjX55KyD5hpWX1hlZp3Qoo4HXNLHWjVxo/R9II/lwdqQ
 +azg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058658; x=1796663458;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O2YGRAozTVPhKu8253iu06T3rsTQR0Pnnl0y43pBOK8=;
 b=b9BgELtBh+WXF27bGSXTFJRGO5E5Btr+1PkXn0h7nTvhfpmTYPvTc2ko8I8eb9hUwG
 GMlUSpDdezyPhnVFAqORS65rGRH5LjG201l1F/vDVnf7OEZsBIxCyN2QgaG0m+pnzs9l
 s0MBkta2b3hnT2MZsWmfL38/BhP3042JS6pGzQUbgEpuJYDj2oG9vH0j+UUPvTQh37CL
 mqDJsgJwAWnVGvn75lEOqs3Zc9AkoEarrxtQgdNgQI+jYjH8THI2rzNUzeDmUL/6+rqW
 39KYqTtWF37hPp/MVDc0IYJawxOHEmpm/4PkXM+krJst165gr5hH/+3kNIUQBD93Bqb3
 3gQA==
X-Gm-Message-State: APuU4Z8DCJNxioNWa/HAB67ZsXRci8TgXwCXWu7P4lwNczESG0xyULNJ
 5pWFECQG/cO4zSPQPRDhSL71PWfNlg6SlCdht+5thdd/p5APdSWPxqegCUgo+kxnBBLihzH17hb
 lQOfdPIUdWhJRo14r7W7zpOw8I4F0BShqSGipFCGUUV10VeQIg4//YNwRWcYf0CKWucGNsj4JTr
 ohur9fSQ==
X-Gm-Gg: AZFdTZfoiSIT/Nq6Dz7o6e+cEm4soY1nhVHG9BWmWM0HjEa5s3SiFbmRNgqMAI8lGe0
 RZxMhVRfQjjyVU/wfAu+sbvvdwje9O7va7o1SftmxGwdxu2SoOAiHeQCaAa1jiEc4lFiVPwJyVy
 3LvYfTbu+AOuVP1e6EgJs/+Q4CeMLUhPxc8gzvb4FEPKz+03YXdj2m5re31oYi9ZVpPUI3LYIKz
 s0tZq0HpJAho8vHsOJdHh0D21rdo2zz9mHNFJQs2T//lm6znd6AYkL0gHl64uz0BI+OcvhGFPsz
 0fXoFPuxQQWGcYJB4jyRMcce1RgakIdSFUuVHeOR2c9/rVuJf5ZJBsSwAfr0Kp+HdYVlq55D+g/
 dm8hgv/sB1y/uGUl5B3LSHBArlj3SZWlgjSIWlLXMbnxNtZRbjLzWBQ9RI6cQbYdxRGg3bScRt3
 a2WGr+9K+ojZc9A6hd1mp0GOQwe0vsBui3FjuZ8rdKBbsKthgLKIj/iF2lh2cZxLUZDj131l6di
 qinm4bcR/AjDyVAds9Nmd7cr68xKo2xH4yI9/lJhAlbbvL3tj8iw1znGr7St+uMMpR4O23TwepY
 ENq8LlB4W+DNDLaVWN+t5qZkpj9cu6tefSl3KbC648kvPbayq8b1CvUZP9Qg58uMDTxcGageoif
 SziXsYBHuVXNfCdcjj53sfl4pwKoBQNJnvDR1rAtmW2oR0/vtUuadu0yr/hoQzcoCl4d0/mNF1h
 Ygbx6NgxVi5ag8Wwo=
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id
 ffacd0b85a97d-4abb6eed70bmr59623709f8f.46.1796058658073; 
 Mon, 30 Nov 2026 09:10:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm41353960f8f.54.2026.11.30.09.10.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:10:57 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 17:10:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
X-Gerrit-Change-Number: 2378
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2378?usp=email>
X-Gerrit-Commit: 94c3516613b04a8a36e29e0472acf167e093fdaa
References: <gerrit.1796058651000.I86381c949009cf6195255509bd3a9130cfe715ba@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkk4NjM4MWM5NDkwMDljZjYxOTUyNTU1MDliZDNhOTEzMGNmZTcxNWJhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <356b4bdcafd20b77dc45773812213f0634f1bc81-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY4u8-0000000057N-46yA
Subject: [Openvpn-devel] [S] Change in openvpn[master]: vlan: Avoid sign
 conversion warnings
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
Content-Type: multipart/mixed; boundary="===============1857970800295461249=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1857970800295461249==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="o4hGapgY80w="; charset=UTF-8

--o4hGapgY80w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2378?usp=3Demail

to review the following change=2E
=


Change subject: vlan: Avoid sign conversion warnings
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

vlan: Avoid sign conversion war=
nings

Since vid is limited by OPENVPN_8021Q_MASK_VID these
casts are alway=
s safe=2E They are required since we
use -1 for error reporting=2E

Change-=
Id: I86381c949009cf6195255509bd3a9130cfe715ba
Signed-off-by: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
---
M src/openvpn/vlan=2Ec
1 file changed, 3 =
insertions(+), 12 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/78/2378/1

diff --git a/src/openvpn/vlan=2Ec b/sr=
c/openvpn/vlan=2Ec
index d44dac1=2E=2E02a9bbe 100644
--- a/src/openvpn/vlan=
=2Ec
+++ b/src/openvpn/vlan=2Ec
@@ -56,11 +56,6 @@
         (hdr->pcp_cfi_v=
id & ~OPENVPN_8021Q_MASK_VID) | (htons(vid) & OPENVPN_8021Q_MASK_VID);
 }
 =

-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic push
=
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 /*
  * vlan_=
decapsulate - remove 802=2E1q header and return VID
  *
@@ -110,7 +105,7 @@=

         msg(D_VLAN_DEBUG, "assuming pvid for frame without vlan-tag, pvid=
: %u (proto/len 0x%04x)",
             c->options=2Evlan_pvid, ntohs(ethhdr=
->proto));
 
-        return c->options=2Evlan_pvid;
+        return (int16=
_t)c->options=2Evlan_pvid;
     }
 
     /* tagged frame */
@@ -145,7 +140,=
7 @@
             if (vid =3D=3D 0)
             {
                 /* retu=
rn the global VID for priority-tagged frames */
-                return c->=
options=2Evlan_pvid;
+                return (int16_t)c->options=2Evlan_pvi=
d;
             }
 
             /* here we have a proper VLAN tagged frame=
: perform decapsulation
@@ -167,7 +162,7 @@
             /* restore the inn=
er protocol value */
             ethhdr->proto =3D proto;
 
-            r=
eturn vid;
+            return (int16_t)vid;
     }
 
 drop:
@@ -175,10 +17=
0,6 @@
     return -1;
 }
 
-#if defined(__GNUC__) || defined(__clang__)
-#=
pragma GCC diagnostic pop
-#endif
-
 /*
  * vlan_encapsulate - add 802=2E1q=
 header and set the context related VID
  *

-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: I86381c949009cf6195255509bd3a9130cfe715ba
Gerr=
it-Change-Number: 2378
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--o4hGapgY80w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">vlan: Avoid sign conversion warnings<br><br>Since vid is l=
imited by OPENVPN_8021Q_MASK_VID these<br>casts are always safe=2E They are=
 required since we<br>use -1 for error reporting=2E<br><br>Change-Id: I8638=
1c949009cf6195255509bd3a9130cfe715ba<br>Signed-off-by: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/vlan=2Ec<br>1 file ch=
anged, 3 insertions(+), 12 deletions(-)<br><br></pre><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/78/2378/1</pre><pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/src/openvpn/vlan=2Ec b/src/openvpn/vlan=2Ec</span><br><span>in=
dex d44dac1=2E=2E02a9bbe 100644</span><br><span>--- a/src/openvpn/vlan=2Ec<=
/span><br><span>+++ b/src/openvpn/vlan=2Ec</span><br><span>@@ -56,11 +56,6 =
@@</span><br><span>         (hdr-&gt;pcp_cfi_vid &amp; ~OPENVPN_8021Q_MASK_=
VID) | (htons(vid) &amp; OPENVPN_8021Q_MASK_VID);</span><br><span> }</span>=
<br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if define=
d(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#pragma GCC diagnostic push</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;-Wsign-conversion&qu=
ot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /*</span><br><s=
pan>  * vlan_decapsulate - remove 802=2E1q header and return VID</span><br>=
<span>  *</span><br><span>@@ -110,7 +105,7 @@</span><br><span>         msg(=
D_VLAN_DEBUG, &quot;assuming pvid for frame without vlan-tag, pvid: %u (pro=
to/len 0x%04x)&quot;,</span><br><span>             c-&gt;options=2Evlan_pvi=
d, ntohs(ethhdr-&gt;proto));</span><br><span> </span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        return c-&gt;options=2Evlan_pvid;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        return (int16_t)c-&g=
t;options=2Evlan_pvid;</span><br><span>     }</span><br><span> </span><br><=
span>     /* tagged frame */</span><br><span>@@ -145,7 +140,7 @@</span><br>=
<span>             if (vid =3D=3D 0)</span><br><span>             {</span><=
br><span>                 /* return the global VID for priority-tagged fram=
es */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
return c-&gt;options=2Evlan_pvid;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                return (int16_t)c-&gt;options=2Evlan_pvid;</s=
pan><br><span>             }</span><br><span> </span><br><span>            =
 /* here we have a proper VLAN tagged frame: perform decapsulation</span><b=
r><span>@@ -167,7 +162,7 @@</span><br><span>             /* restore the inn=
er protocol value */</span><br><span>             ethhdr-&gt;proto =3D prot=
o;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
           return vid;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            return (int16_t)vid;</span><br><span>     }</span><br><span>=
 </span><br><span> drop:</span><br><span>@@ -175,10 +170,6 @@</span><br><sp=
an>     return -1;</span><br><span> }</span><br><span> </span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#if defined(__GNUC__) || defined(__clang_=
_)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnos=
tic pop</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#endif</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /*</span><b=
r><span>  * vlan_encapsulate - add 802=2E1q header and set the context rela=
ted VID</span><br><span>  *</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail">change 2378</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2378?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"displ=
ay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerri=
t-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I863=
81c949009cf6195255509bd3a9130cfe715ba </div>
<div style=3D"display:none"> G=
errit-Change-Number: 2378 </div>
<div style=3D"display:none"> Gerrit-PatchS=
et: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--o4hGapgY80w=--


--===============1857970800295461249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1857970800295461249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1857970800295461249==--

