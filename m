Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F04606A32D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h9D8j/8e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=i3McNkV/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=La8VQP0l;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DFWsKE4s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vdYvPu5aReu2Nxp+xCZFdf/BZo416npm9GmGreXF9no=; b=h9D8j/8e9zhZ8NWsFmL2j9ggsJ
	qo3X8imrkFdRstJF8oWITE4QrSWsiDnQ7mWSeYDniCFCXjNbDXZmO5lGLsqVFLQ0OA45XBKYihNlJ
	4jtK0MR59tLR+eSEKpG+OVak+Lc7/CHhQpl0tWfdxM1jFvieeUxoDncICMhO65hBZHT4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd8tM-000000007cv-1UYP;
	Mon, 14 Dec 2026 16:27:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd8tK-000000007cR-3cyK
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:27:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aZR7LImEfQUlONW10Bd0w3SDNypTc5vt/xqgUA41aVE=; b=i3McNkV/Cmy17JvV47z6rfZ4RE
 1j0zf0t/p4q5Zfp9xU9CIxR6QAoG79nsLe5ZBBeoGVedJ/2JmF8p3hb3DjMe9VrZGp6EmQwUnIMsi
 XVmzjVwfI/qa6n3VRh6SkCOYB1U6Ha8P0ZZnBhYziZsNRXO4AE8Okl/7Yl7Ny+kUwZyo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=aZR7LImEfQUlONW10Bd0w3SDNypTc5vt/xqgUA41aVE=; b=La8VQP0lyFdSTQoC9pptlr5Zao
 YeYf7OuVIJH6ahblT+Yq0wS+65KCNMUINgu+rRiOT6ONTwGF8P73Oqh/i8/uklDvu1IgVf6p/5UOY
 OQJ8kA0R5jwbuYXjw9rp5g2BgFEF6O3GjGCAm5t/6NTiVDjQ0jycdXfSQmCrc2m9CCzA=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd8t9-000000000wF-3WiW for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:27:01 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so2770809f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797265613; x=1797870413; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aZR7LImEfQUlONW10Bd0w3SDNypTc5vt/xqgUA41aVE=;
 b=DFWsKE4sF6ncuzvI/jIcf4KsTaJAkhZGoRp7+KCJfQnFJuElO25pUxyQQ8bjkcpHC9
 t+kcYsMY+gsE0kNST54X8pRFQcxfu2+4QBaAESAEYBe3rJq05p/wURsGgsuMjRyolVuY
 H1uMNwW/svcqr/oriS/b7pqq404UwsRa+gMA0CRkGBe5oaIh3nU1y2ybE+p499O+Hv++
 3gEG7OwiRrgyma3i3Z5taXcyz8Y5xwb8fGGJpeQSOHC/49blCHoPHUy7laYnEHtJl2FG
 4arFc+E2tbYm1pCd2jdlMo6v/S7hrosTRfhko9nFItrwVxQB2YZCLWQkX7yIjX2UUwSZ
 33LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265613; x=1797870413;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aZR7LImEfQUlONW10Bd0w3SDNypTc5vt/xqgUA41aVE=;
 b=hLjKVJzqaCwAIk8AzRokxH2E6Pi0SwXuF+RykJUE5u0BUDSgDq50EE7PJ+QKILDh6D
 YrlnBjynw7hHyeceiim4Cff43nm7QDGW0Ecu3VjUWr3/1K5CH1wfsaNhKVN4CwEh+Hqu
 4JwR548mM69fzLpdYyfnrbQYWzFz5uD4PeTV1Aft1tXkcYE9JviLN5vsm0sIUV5Xyb8O
 cB0Y2/Zvcj3ehvsdd//WYO1XxAP0gUf+Q5BhGgtFELm9UEYPxvhdeTWecX7vexCPgZrM
 80oUk8qgybQxZFOFhpW88iuyRe5tSpEcphZY2sq8iPqC6aWyy97WSwjLBwgsk3I+jdVV
 Y1Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErEf9qlohQBt7qEUBKOkdQvJJ68Ea+j+QzncDcd4g5Smc5CI0CFdlZstcJBUfpWevXYzYIiZN5RZWr1GnEZw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE1EtnYxgPkWxQzqWqB6SOQLvk2QQMHcaMCB+Pg89vTPw+HzuxA
 XwNIYEg/3TLvdb15P8SbhhYN0QDp0NtjgUwNSjrotnEEhGLAJjxqZ1EQ21tjcFSji4Uk3dDh4mD
 6kExLq800Rsbxox4ep6KIi2+Z4QU3bG0ZD2B2CRUGIAdLcII+2uxU9ej/m+HChXHDxWaU
X-Gm-Gg: AZFdTZdMoPfdpuaILwI0nqCCTTNbd3hMzqiSaHXauZmQz+pAJOqJuu/2niB698KRLIB
 g1sv21DPVdxcNyeDA6iv6cYGTlQX55G6quzyvvygB1o7yz+D6/fSy4O1DHbszr174MCTDNN94OR
 0fmvb9Pn+UJcdn9I0ZXk6TbftL70xBvl8y0zdaHrkaWkPulTy15DN+g+41wD3/c27XRM3fc6KOv
 XWwbBUc6etcb4BEdfWEA7CKvwoFjfMov1+JAo6pUgcMLp85gY6f07LTYgTzY9qfCUYee+HpD5pu
 a4pF1qnfnXMUmZxG42IQwACLkmjR+akNo0VD+mQIexSJfPT6EdsSmZ/x8YD9fLUfFE5QzB7Comr
 lmhfUpxsTYLw6FhxzLZsc9ebyZmFi5QMEK15r+hmBjaKtTgL/alYLpj1mX9mEbJhsvNSB2SjyRm
 Mc7zGdX2g3YfNC3bjCyKbaVR4lXVizfJXbSnDLrtZwxvCqduV7WCy5WghhIQp+/CkxRelocnhZ1
 P5hpPAGBiKIk88XIJLXv5ilDINgUMJUhFK1C7Enr1SRP4xRVhQIpTj2pgJWZF5qD+9g2yYfJ9LP
 zCd64AOVNpEp33oZGZKz8+x6MinhjD+o4uxqkfUPcz4dHOiumX8iPghv6UPWbDp4ji/xSWNdEVe
 eMJHyHub4Ip/22+K/TeWunKkNPDTxBGBsQLVZlYsQ9Dx7+NeeO3RZ05MqjVTmLGiPY+nFPqsO+e
 wDDU75jfcY5GBSorTjWC55rney+gvVUlvP+uszCA==
X-Received: by 2002:a05:6000:490b:b0:4b6:28a0:2b2c with SMTP id
 ffacd0b85a97d-4e55a11e199mr11768821f8f.21.1797265613017; 
 Mon, 14 Dec 2026 08:26:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm11376761f8f.9.2026.12.14.08.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:26:52 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:26:51 +0000
To: Nexory <NexoryOSS@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie0f44579359d735c9a903185024f1cfb1e976dcf
X-Gerrit-Change-Number: 2408
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2408?usp=email>
X-Gerrit-Commit: 3330752a340b2f1a005169cb59cfc01c310fe9e2
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:26:51 +0000
In-Reply-To: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
References: <gerrit.1796340891000.Ie0f44579359d735c9a903185024f1cfb1e976dcf@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MzQwODkxMDAwLkllMGY0NDU3OTM1OWQ3MzVjOWE5MDMxODUwMjRmMWNmYjFlOTc2ZGNmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c503fd7491544b3d82242497c371d07019f7a861-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd8t9-000000000wF-3WiW
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl_ncp: match
 IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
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
 openvpn-devel@lists.sourceforge.net, NexoryOSS@gmail.com
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6583831609021231476=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6583831609021231476==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UfaCPeyqBhQ="; charset=UTF-8

--UfaCPeyqBhQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Nexory=2E

Frank Lichte=
nheld has posted comments on this change by Nexory=2E ( https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2408?usp=3Demail )

Change subject: ssl_ncp: match =
IV_CIPHERS and IV_COMP_STUBv2 only at the start of a line
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Build-Request+=
1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie0f44579359d73=
5c9a903185024f1cfb1e976dcf
Gerrit-Change-Number: 2408
Gerrit-PatchSet: 1
Ge=
rrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichte=
nheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Attention: Arn=
e Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 202=
6 16:26:51 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--UfaCPeyqBhQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Nexory=2E </p>
<p>Frank Lichtenheld has=
 posted comments on this change by Nexory=2E</p><p>Patch set 1:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail">View Change</a></p><=
ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Demail">change 240=
8</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2408?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie=
0f44579359d735c9a903185024f1cfb1e976dcf </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2408 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;Nexory=
OSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ar=
ne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 =
16:26:51 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No <=
/div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></=
html>
--UfaCPeyqBhQ=--


--===============6583831609021231476==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6583831609021231476==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6583831609021231476==--

