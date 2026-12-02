Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1BA606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=B/DlGmL8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MbpwdhbB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WfmZ79FE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RbzZtzxd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=twsGtXfGmHpSBx5h3PoMRhtuJm552xG+SkNyrbvcbXA=; b=B/DlGmL89zmWd287yPgbk0KsvE
	oUvqezyDvIElbVo/XV4JMkfX6NrfoU5HVZwOcmkYrDJOYV6ym9eX3a35bBxfNADSv3Nh4IW8SBq0Q
	NIqyFwRA5M0TaFhQADzUQpTRewIhY806DGZoXgBUgRWrYqKuP/eczmsLJprD/6/Zcyfs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYjSl-000000003nU-0fJR;
	Wed, 02 Dec 2026 12:29:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYjSk-000000003nF-1wq3
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:29:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CvxSUhcLyi061AgrIsi/0BcYbHvvpIy0lrlbtUKkQEE=; b=MbpwdhbB3+ZTkpPgnbSGauuA3y
 JF5Ymh33gbeo1i5g3KbcoUoit3y5b/qUNxfImYEvzZWvNeINpJZKochm9elzEmvlk0IX5b5pcH9D/
 TQ8dnYwGs1AUlI0jhY0oBdoeVDnQdRx/0ey5Yo32n7YN81WNiBsCgzWF9mtDEw6U2nPs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CvxSUhcLyi061AgrIsi/0BcYbHvvpIy0lrlbtUKkQEE=; b=WfmZ79FEOk2R4kdrIx5anxCQi+
 Tbga/pBi/Gq1kDf3ZeQgfYFcVj2kc/xGPRQ0oDjy1zPXZ4KCh7YPikAGAEktZl7cs2EhQUwcRtToM
 4wp4kklkDC18qQ3LKHOjy9dmzCfDScFxQbsKeO8AIJvJA04IKohFQKlm1+Q4mvzSCBNk=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYjST-000000003FK-3gGE for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 12:29:15 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so2180239f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 04:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796214547; x=1796819347; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CvxSUhcLyi061AgrIsi/0BcYbHvvpIy0lrlbtUKkQEE=;
 b=RbzZtzxdp11s+4GgqEPknXdY8PzHH2FveLGBIcB77GSxoP6sfZf3tFf4YABA+5+vYM
 8lA4Ge5MTfg9mn7k1yeVgcQuSQRFZzhhTERuGBD7BFc/pmtZyXXdjdM/7g2jTqBPM32S
 /+c7adJsmvtOpEGwSszq/rNDnGkWqZEFb792gjZer29w3jVWLydpMLi3B4aTE4knzvWf
 SFDRXlGXHmYehOysLSHa0Ndk1dhraxX34NCsGAjHExWkmYpTswbRsuCHCPaHMD+SRtOJ
 i/T/ocVxzPlN7sZ29e+21BF9/v5RyKN3jDmGRnYSANRf2btbbEVwCrMVq/073D1pfSze
 M1Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214547; x=1796819347;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CvxSUhcLyi061AgrIsi/0BcYbHvvpIy0lrlbtUKkQEE=;
 b=1UCM2GUKdZsczWYPdn7QL7TnIspCLocQXTHH1RI3+LEJBidls8d2AKZeoORDiOEamz
 v0gAH+6XxWWK76i9O1ZmGO5DcRW2nKsQrteCUiP2CJ/T8zY6YOZaBZaGpolyRZBCZWhN
 Dqd8Y2mpN/FxarDP3z++bEcFIqIAHXKTlK3oYc911V+a0HTavvqXCPBT3RyM0Lb8pt+N
 nfjbNPj/SJ9Mf3L3TwsI8nPB8SEbn7mgEDjKdL+RLWZ+fvkaqk67zNnTIV2ZNUEgEWAc
 N75nsjGORj98+ArYm2LugD9PVCU5U1txLE4a2DU9KXv/ltvsTZNRLF2tkKTuSCuOny3l
 Axzg==
X-Gm-Message-State: APuU4Z8hxlT27RXFi+eYFg59ues02Nt+daB07Lv/8WIqkOYaEcasZOJP
 9ehF8Zd9QCUy1h8kqvZFYFCeS/KQO7wVmk2SdFL4AVd0L5ampuHzdSgx29JqMukzyIQiKZztCmi
 d4z4/hbtt8G+BjDlvdH5TJQOhPHfZRs/+7gnRZzEzzjKUdkJJtOyX1H4hydG3iikEqaZMdDrRQh
 VODNx9/w==
X-Gm-Gg: AZFdTZdTy3zGu/rID2K2KfuZEdJJcAGKMdItgUb6XVWbUKQQ2c1tUrz5A9/k9Q56UJh
 eRpndC4oXkNC8HC2aPp4eE/u6l6zTtwMV07+Me/K9CavlE45mUR+UGIJEVwAkmiKak3aCEPNSjg
 /L4H5v26MuF8csRY5iosV03Q6UXCm7+uVpGqzZV1NssJEAlCNiRoBWYBTKe2pC33WQmFvopGGyy
 QnPvbzcwRKu1anHj+1JAgQb7FNBbmglorEgcVFnTXOsJMsjxCEy7zMO1FVuq14dYKm0XVw+qzHe
 L6/sjCMK8kEgWfdSUEHWX3m71ObKKrSzDhsgDN9aqt8HrcWvQzpI7wQJzH7nnT0bJ1+QdRru+g1
 YgwQLDoZ1WlFZ5yBjfc4UegtYpyfbaBtpHdHsTqSAo6NOOAFTe8kaPjtwUB1vo9P95z8KlOzKbV
 yErPtvCK4MoDKlj2REkOo15IMllAkeA0fzfPKdQSS4w8q8AZa5EQ3IF2KHBeXT+Po83RkHkVmoI
 D9ZyoWjhIUmN8wg7AKjVhfZxcmwMc41Hsyi/BDp3rlqm1iNcFsiqdXFs3E7O3adGvYjv3+x3gfd
 in+C6pPObn6vThJUy/qcLwjjWZ3dQROXNYCnM7e5Vj7agyGR34D0ITttGkPBOPnPG4TFpXgZUkL
 z9cT27zTL0or157icCqLtgFZEGBvbLEdH1wmLLKEH/pAhXsJZ8gWGp1cJe2Fjlrpbquub7a3AMt
 TT3fmpv28ugF6RQg==
X-Received: by 2002:a5d:4b8a:0:b0:4a7:b8ab:df75 with SMTP id
 ffacd0b85a97d-4abb4f5a070mr62429210f8f.44.1796214547128; 
 Wed, 02 Dec 2026 04:29:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f281sm73994991f8f.22.2026.12.02.04.29.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:29:06 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 12:29:05 +0000
To: Max Fillinger <max@max-fillinger.net>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
X-Gerrit-Change-Number: 2389
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2389?usp=email>
X-Gerrit-Commit: 731de6fed960f5a874ba1802ec261717485833b1
In-Reply-To: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
References: <gerrit.1796205990000.I24d3e80182e4121b3d84c3bdc07d3172f872da8f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjA1OTkwMDAwLkkyNGQzZTgwMTgyZTQxMjFiM2Q4NGMzYmRjMDdkMzE3MmY4NzJkYThmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c573ecd88c8c994365063a2aefdbb30312a408da-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYjST-000000003FK-3gGE
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Add cast to
 BN_num_bytes return value for AWS-LC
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
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2623479103457175290=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2623479103457175290==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6aDyIm3RhBA="; charset=UTF-8

--6aDyIm3RhBA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Max Fillinger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389?=
usp=3Demail )

The following approvals got outdated and were removed:
Code-=
Review+2 by R=C4=83zvan Cojocaru


Change subject: Add cast to BN_num_bytes=
 return value for AWS-LC
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

Add cast to BN_num_bytes return value for AWS-LC

The return =
value of BN_num_bytes is int in OpenSSL but unsigned int in
AWS-LC=2E This =
caused a compiler warning, and causes builds with
-Werror=3Dsign-conversion=
 to fail=2E This commit casts the return value to
unsigned int=2E

Change-I=
d: I24d3e80182e4121b3d84c3bdc07d3172f872da8f
Signed-off-by: Max Fillinger <=
maximilian=2Efillinger@sentyron=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@m=
ailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2389
M=
essage-Id: <20261202115302=2E879-1-gert@greenie=2Emuc=2Ede>
URL: https://lo=
re=2Ekernel=2Eorg/openvpn-devel/20261202115302=2E879-1-gert@greenie=2Emuc=
=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openv=
pn/ssl_verify_openssl=2Ec
1 file changed, 5 insertions(+), 1 deletion(-)


=
  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/89/2389/=
2

diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/ssl_verify=
_openssl=2Ec
index ee29691=2E=2Ebb5d26d 100644
--- a/src/openvpn/ssl_verify=
_openssl=2Ec
+++ b/src/openvpn/ssl_verify_openssl=2Ec
@@ -61,7 +61,11 @@
  =
   BIGNUM *bn_serial =3D ASN1_INTEGER_to_BN(asn1_i, NULL);
     if (bn_seri=
al !=3D NULL)
     {
-        int size =3D BN_num_bytes(bn_serial);
+      =
  /* Cast the return value of BN_num_bytes to unsigned int because it is
+ =
        * int in OpenSSL and unsigned int in AWS-LC=2E The return value of
=
+         * BN_num_bytes should never be negative, and if it is, the cast w=
ill
+         * turn it into an unacceptably large value which will fail th=
is check=2E */
+        unsigned int size =3D (unsigned int)BN_num_bytes(bn=
_serial);
         size_ok =3D size <=3D MAX_SERIAL_SIZE;
     }
     BN_fr=
ee(bn_serial);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2389?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: n=
ewpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I24d3e80182e4121b3d84c3bdc07d3172f872da8f
Gerrit-Change-Number: 2389
Gerrit=
-PatchSet: 2
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-R=
eviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>

--6aDyIm3RhBA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Max =
Fillinger=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
89?usp=3Demail">View Change</a></p><p>The following approvals got outdated =
and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">Ad=
d cast to BN_num_bytes return value for AWS-LC<br><br>The return value of B=
N_num_bytes is int in OpenSSL but unsigned int in<br>AWS-LC=2E This caused =
a compiler warning, and causes builds with<br>-Werror=3Dsign-conversion to =
fail=2E This commit casts the return value to<br>unsigned int=2E<br><br>Cha=
nge-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f<br>Signed-off-by: Max Fil=
linger &lt;maximilian=2Efillinger@sentyron=2Ecom&gt;<br>Acked-by: Razvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2389<br>Message-Id: &lt;20261202115302=2E879-1-gert@gre=
enie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261=
202115302=2E879-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &l=
t;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/ssl_verify_openssl=2E=
c<br>1 file changed, 5 insertions(+), 1 deletion(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/89/238=
9/2</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/ssl_verify_openssl=2Ec b/src/openvpn/s=
sl_verify_openssl=2Ec</span><br><span>index ee29691=2E=2Ebb5d26d 100644</sp=
an><br><span>--- a/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>+++ b=
/src/openvpn/ssl_verify_openssl=2Ec</span><br><span>@@ -61,7 +61,11 @@</spa=
n><br><span>     BIGNUM *bn_serial =3D ASN1_INTEGER_to_BN(asn1_i, NULL);</s=
pan><br><span>     if (bn_serial !=3D NULL)</span><br><span>     {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        int size =3D BN_num_by=
tes(bn_serial);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    /* Cast the return value of BN_num_bytes to unsigned int because it is<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+         * int in Op=
enSSL and unsigned int in AWS-LC=2E The return value of</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+         * BN_num_bytes should never be=
 negative, and if it is, the cast will</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+         * turn it into an unacceptably large value whic=
h will fail this check=2E */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        unsigned int size =3D (unsigned int)BN_num_bytes(bn_serial=
);</span><br><span>         size_ok =3D size &lt;=3D MAX_SERIAL_SIZE;</span=
><br><span>     }</span><br><span>     BN_free(bn_serial);</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/238=
9?usp=3Demail">change 2389</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2389?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatc=
hset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<di=
v style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: I24d3e80182e4121b3d84c3bdc07d3172f872da8f </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2389 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> G=
errit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--6aDyIm3RhBA=--


--===============2623479103457175290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2623479103457175290==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2623479103457175290==--

