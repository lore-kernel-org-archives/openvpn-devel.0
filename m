Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25595606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZlC+tZvc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h9heSuov;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QKiqlNsN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=b0Y3PRZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NPeqn6PSUFqx0NHs7G1tGYDENqiO6M68IvO0FmF/1yw=; b=ZlC+tZvcn8JcB1deMPwU+oa2mo
	E17gOUrn48zX7sh5bhs4xUBPoxmiQLtiJCEsKQpUVeRqVwMYa5jZ+a9wwdnuEb9HjhSXyUT/SX3nk
	zDm5AdAT2ZqmTERDgCr2Ca939+BilPotbG2wk74WN6mB4MdA//ouBklYffj/UdgZsJd4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ9Ej-000000007eT-2I9o;
	Thu, 03 Dec 2026 16:00:45 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ9Ei-000000007eN-2o48
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 16:00:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SOphN/BinN4SPtwOL+PALw2sAVYehHxzxELcwQvTbiU=; b=h9heSuov4Ocv/7NZ+8zYcxpJM3
 CKJLtAH+C8BPsk2fyxHPAfSc4uY0ihZGWWqoYcaFapcUdpqqWoWNTi7KpVfkeKWzt9CDq2F+0eR4d
 MhBiIt8+iRBQ7w8XRNyiCb8unGRw6BILzhLkKcJ1DF3isE45D2uyR/EvgcYrpx15JETs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SOphN/BinN4SPtwOL+PALw2sAVYehHxzxELcwQvTbiU=; b=QKiqlNsNTIrVrNLShm1EKRJGqd
 JR8Cz95oYIPccAOP21GqZMoErDIYGyuf82Bq6Q4EGRYF+s/i+d2NFkgltS3WB2QXjPVdPqt+63F5o
 mTZaAXd0aUXsc2PGkn9zQ8pNkGrVoSnXHc+MxlpUctjWCmrVcEDgxFnvrKatFEPfwzCg=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ9Eg-000000005ep-0AjT for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 16:00:44 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so86673685e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 08:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796313634; x=1796918434; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SOphN/BinN4SPtwOL+PALw2sAVYehHxzxELcwQvTbiU=;
 b=b0Y3PRZkiPcRceoqh/RrxgPUzqdtlf8Le1fAQe+jwySu/HVdwz0BmXGsFjifXDp3lP
 bf1zkAG2VVAOoAJajIsKChXTCnZ1rp5OHCmv+g5TruLiSEc9n2f+H93oq3lpw4QjPfmh
 Z+kgqW1G3aopXyjgzboO2LtLRPbtOCED+9BSxiE0KaIOhC7DUBvqcZSAk7JmjbBe0U7K
 NVIpRbDdcNrvuAB/woX3bC5Xj0Ud6Qr/Y2dn1di3IHnvaXSXkWi7Z5EWJZ4cYFXKWBt5
 sDcIl5hWzUUmklgRmd/uWO6LkJCKuYa5qLBvbKUPo4QPt3yjwGf8veFkjJDeBeOLRa5h
 yr8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313634; x=1796918434;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SOphN/BinN4SPtwOL+PALw2sAVYehHxzxELcwQvTbiU=;
 b=ZSRQUkl2VFyn1OZv1nLB5yvvMTBvmjigsxc7/kVZh+OFgfTxUe5OlxZxXsCvzZmPc0
 K3hr4vIf7s8uen0Rj1ScZzrIr5bSfipSbUrOM2sp+Pymq49Lvm4a6m6cHW+giOTReySs
 MErmn+Z7eVPQ4nrLsJsxGffnQloyI/Xf91OzXdQthUMCZ/v4Vgf4tZE/QPEPY27fLGP5
 b2r1/ElrMZm6AzsQo1N9b8gTvyzlnu3CN5aexINwm2sT9OzVmKckr36REmSgG0/4iUmD
 iszSeh+i+L1CLJWEGb1+gCDY3eM08/eCmjWdJhKhijcDGR96zOAt8WVF2Ovmsm+e6b+H
 T6Aw==
X-Forwarded-Encrypted: i=1;
 AL+hErGU2XXSs8vDKuMsM756VNg/A5lry6e8uvyWIXTdp71yjOF/HAmsQhtjfhel8VU09qpsVjtEXh2Qy8ywTFyR@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/sBJ+rxoxJKe62X10/eBTF5UJ94lDJ6i6W8fE1SBIzsjz0/HcR
 SNJEHtMlpjRTBrjy8zuh2nAvh9Jp1gzXzWfcf2ANMeJmAGADecehNXnk8W65MVhDNoBRzsdu5il
 KhL6tGomOLEHpX21bGFsbIRbZQVkuEA5vercbssEUGy6F02pYrSHNwLInogKO+4SNf5SIM2P+lV
 48xC6oIw==
X-Gm-Gg: AZFdTZeSl372MNEyuTvFrmkC5O1iOdBwgpNFiEAVb/fd7/MkhYoHy3nj/BmaAari96Q
 y8gQQGuRn4oelfPj/mAgeEYE4q2X6fiZ/Sx+K5FBvq3Kzmk8mHrfRG5aRB4j6x4WirW38TuoXqw
 VBZPYutJPCN38XqAYSIlko7Lql2ECjWNJiF27M42/GDP/J3bhpriyUWTE+HzTH2TZgJT+P7PAdE
 PYffNCk01kfzzsjPbqyN1w8HDx7MSUQhcGsFjCge5zZDKfDwum0wRNtpVmxDnTtixaw1+aaeHeI
 g/owjRGDu/Gc6fDLiX/xnnrpfm26O0RzHMvbY5X4Q3fnjtIlE6vYcnEsIbbVQXYT8l3+xKY6lfr
 chgAkQRubfNswwtINt+ZGWMr7gibvyF+6ZLkf0XIbaQheGXC++ptHNvs5KCPbKiViRQMfyoaiqC
 djbxU1WW8uo4ZBYEtPJ8AlIG0K8+7VekhVT41l6JVPAWlAbTtUPkS4Bi7b7c/zAcc/NKNkpZYQA
 4ZerpmC3adqyWDJa9YFHL8CFCo/YNPirVU6MCgflch+1K3/yOk6ooK7Dv0PlkadCRFhLVFdcLSW
 4pqaVr4SgB4T2L5Vgbd0HU3ootCp9FEy143tawxmbZUvQ0prFV+s8RUBt6Zx7JL1mLp+eszZrnj
 iIi9hXLBSybLgjIvk9dWU9oxktu6/VycAOf8l76CEYn/gUmBVx/QcA5DNJjYTTN6De+ATIcFgue
 s=
X-Received: by 2002:a05:600c:674b:b0:4bb:6947:3e1d with SMTP id
 5b1f17b1804b1-4bb8892c0fcmr754446115e9.20.1796313633971; 
 Thu, 03 Dec 2026 08:00:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe003108asm82807515e9.1.2026.12.03.08.00.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 08:00:33 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 16:00:31 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
X-Gerrit-Change-Number: 2406
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2406?usp=email>
X-Gerrit-Commit: 83a0e305369754ffe4d100230ab03534f89cfaef
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 16:00:31 +0000
In-Reply-To: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
References: <gerrit.1796309718000.Ic4a2611bcd77f2c00fe9176ea034996cd35f7988@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzA5NzE4MDAwLkljNGEyNjExYmNkNzdmMmMwMGZlOTE3NmVhMDM0OTk2Y2QzNWY3OTg4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8dce838ec4480c7f803f3c10fef03ebd742b0fdc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ9Eg-000000005ep-0AjT
Subject: [Openvpn-devel] [S] Change in openvpn[release/2.6]: openssl_compat:
 Add X509_get0_serialNumber for OpenSSL 1.0.2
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3067048882932720658=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3067048882932720658==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Jq7cOggQRAA="; charset=UTF-8

--Jq7cOggQRAA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail )

Change=
 subject: openssl_compat: Add X509_get0_serialNumber for OpenSSL 1=2E0=2E2
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:=
 Code-Review+2

(1 comment)

File src/openvpn/openssl_compat=2Eh:

https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406/comment/33a404e2_30750aa9?usp=3Dema=
il :
PS2, Line 219:     return (const ASN1_INTEGER *)X509_get_serialNumber(=
(X509 *)x);
This looks very correct, so it's just a matter of style, but us=
ing `x->cert_info->serialNumber;` directly (like the above code does) avoid=
s the cast=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2406?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: release/2=2E6
Gerrit-Change-=
Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988
Gerrit-Change-Number: 2406
Ge=
rrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit-Comment-Date: Thu, 03 Dec 2026 16:00:31 +0000
Gerrit-HasCo=
mments: Yes
Gerrit-Has-Labels: Yes

--Jq7cOggQRAA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail=
">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/openssl_com=
pat=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin=
: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406/comment/33a404e2_30750aa9?usp=
=3Demail">Patch Set #2, Line 219:</a> <code style=3D"font-family:monospace,=
monospace">    return (const ASN1_INTEGER *)X509_get_serialNumber((X509 *)x=
);</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap:=
 break-word;">This looks very correct, so it&#39;s just a matter of style, =
but using `x-&gt;cert_info-&gt;serialNumber;` directly (like the above code=
 does) avoids the cast=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Demail">change 240=
6</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2406?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: release/2=2E6 </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ic4a2611bcd77f2c00fe9176ea034996cd35f7988 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2406 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenhe=
ld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Comment-Date: Thu, 03 Dec 2026 16:00:31 +0000 </div>
<div style=3D"displ=
ay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerri=
t-Has-Labels: Yes </div>

</body></html>
--Jq7cOggQRAA=--


--===============3067048882932720658==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3067048882932720658==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3067048882932720658==--

