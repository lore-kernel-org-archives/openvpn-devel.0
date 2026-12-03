Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7114F606A335
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kYRdc5DC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ZlEUkv86;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W4ZOokBm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aa7v4EUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4uRV8ii/UDBySSJ+XjC6FzdO4Zvo5cbcXbboPnzpa/4=; b=kYRdc5DCFiXtm5IQkHgE7x2HOX
	Me4Qla/Mxo1bZGMjAaMpnv3CuA2BUwzisehShBMdfvUrn6dGsjoELrXiQScUwvPabc3ZThc9Arf3t
	CfxTou4ZVg3Peie7RCNf/fJY6DOaqJvqyMvtWkNU+7DOnsMwENWTUrPNU7viVcCzkHvM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ6oW-000000002dX-0gdT;
	Thu, 03 Dec 2026 13:25:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ6oU-000000002dP-34BM
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:25:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zvDmgJW1htkBHQLAf+DED8FxEOvhvP/xgHuPoAWaRLY=; b=ZlEUkv86QFLjIa7Lxgk9sE2VZB
 nG4ml91XaDPsfEoxTOwYP6Z6h7fbB41KMEp08msx0mW4pgEUkKPT3Voxoy+4tDSVcSibNQ+d++hkS
 wNyiaZ76mGVg1Q+yRqwHDuHFR5inI2RkkFLyc3ELJcM46Tc7YMthx6kj0sLsDHjBpC/c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zvDmgJW1htkBHQLAf+DED8FxEOvhvP/xgHuPoAWaRLY=; b=W4ZOokBmGSKIx+css0QjQSOzRj
 o9KJohIJJxg6sKaF9REots1XD9X3cvI1aEgQB58drd2qA2QFC+tH6eiMohXhP5hTECcLXRZdkaH9z
 Ux3XupujwHsxeySU0EmrXa8+eWU2tkNTLBtTv5Ebc6ia/+873YrXSvlRRccL/R0ucbvg=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ6oT-000000001zg-1s3q for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:25:30 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso145217655e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796304323; x=1796909123; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zvDmgJW1htkBHQLAf+DED8FxEOvhvP/xgHuPoAWaRLY=;
 b=aa7v4EUAsZefGjd5e/Id9YxNHt/v0AvqR+/0UjxevDJ0pvwjORlKM1w92NZ0edpnAx
 VXjPPSDvscLsG3iXm0yPpnMllEztQE+RJH26i2NoB8jM8Q+a/ZekmUo/PLQMwzIFcwq4
 7dtmaWOJY6shFNIWqTdwLuMbQ+KUHW7vIZrp/0A/72BBV9eJP1bicvASdqhok8hwFK/N
 6eYnG5DlK1yMc6Bnvv3oyndj0yiLt12PVMLt3pBSqV4C8ZNX58Z//BwjbisUF5iCCGOT
 Q7Pg/nbXc7qd+XtPgcds7KZYyVTMDMHZ2vkqFkx0whD9YwX4OSR3ajiOtoNeWeI0fPLj
 song==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796304323; x=1796909123;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zvDmgJW1htkBHQLAf+DED8FxEOvhvP/xgHuPoAWaRLY=;
 b=RDJbsLPMjrEQcyFcVLc3K1lwPn+RvVQqBNE+Q3CjwRh7fxD+ubxTI1SwUI8eaYvbkA
 e+EQgUAMwdMYw4doug3hAXxwMzQAlRWK3A/Zv4L21qyL7syKFlS5CTtgToW1EoiE3eRN
 2njNJ4ofBK4KUAejRAeryFWT77xdVNeYWSWHEKRf9uMswG6QFNV3smMLSiUXjgXdP3wh
 NbBDmmOrldO0RKGvndoShDTrIAWFjAxy9+QNiTkH8+43bJP2WzJntS4fnt122G6nEGLn
 k733/o91eguXg/N6pLiDKlHF+UVPzcsnpJvoU7f+uMXjhXM340oFbIuCIw0ljpH2bt6j
 PTlA==
X-Gm-Message-State: APuU4Z+QnamPVnciq/+eNOdrOhHhFzJ+UEcVczZ0dJHvtv5SWB/TDshb
 Z9BYYTqwbdQ7NojzZklbbo4Dews93gfNOrd9Fi6b8LkJOXyBOHlYKAIxMtPWsf+9pl6LbUDqMph
 BWOHo7+CP5cTI9C9Fyw6xcsGccl2J4IlIGjKVlXKd/vBe2cSwYdW2k4i5M9f31FNYPKUoXQJKSw
 Zedzu2DQ==
X-Gm-Gg: AZFdTZejoYAT15OWk8KY0Rvuq8OOT1z6hzBPmcP+O1Bb2cervJPb7fbx9gaviktJe+K
 UpZS3R/zI7ZbcbwLl0tWzZA/YWMwhuFHRLV1jxSxqVUDJ93zYBIo+rihrGllyY+3J68Da0wP93w
 4peyRnw9UY8uvqM3DXrFVzsutB8kWjXGIu4r/U5oSEmOwklEQ5zlzfnmEWXTdPm0Kw8qEvgGONm
 0apsxXziBkOHel47s7hf2sQdP1nIGrTfIFqzRDwCb7dmHu3R//gHTfWpNWtOBaZz9JxgvMNisPD
 fU43tIiu7Nq7LGNBPiuYcuGbc918hyYXV8jcL6V4wJx82TVDUwrsYZXEG5lfLgIq2p2buFppdbf
 TTSFxT4hq31JswF/jmEv8rAO5CpWZQVED6lkh5Lc1wDAd48mqf85SZnBb9NAhVW6xvE+br3ZCqs
 545upsI4L3B2BDGXORQ9KPevpa8cHVJSOpa7YqKCHXbU80SRouaz+SufAz6MWN1pAUMl3MdKS7D
 V3NKWjCJcU5BJTOhnnJwbBf9MjbKbEBfOkUdjXolOxHNQSkCu6YGdnd5HWSm+ViZoo1ZomK7xMO
 5E4691/V3nzJbMFpCPo/eMf1nBTS/ah19i60UYJhKpvjT2GSM1aWhQ1h0rIt/dKkClHZi9SjPnE
 u8fCXANadrcFfvbDNNjM730SSl3PqrQcOM248d7wkAP/IO0K5RIbeTIDtGEj+tnPB5xEWEimylv
 vfnRaw2YweXoUvkQ==
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id
 5b1f17b1804b1-4bb88811c82mr817090705e9.12.1796304322673; 
 Thu, 03 Dec 2026 05:25:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff53b41sm87902585e9.0.2026.12.03.05.25.22
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:25:22 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:25:21 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 11
X-Gerrit-Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5
X-Gerrit-Change-Number: 1859
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1859?usp=email>
X-Gerrit-Commit: db37f9852f23ac437ee58ef27727981dcafcd407
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 13:25:21 +0000
In-Reply-To: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
References: <gerrit.1787327336000.Ib09bafabf612e9501ea757647c86a450c73228a5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzI3MzM2MDAwLkliMDliYWZhYmY2MTJlOTUwMWVhNzU3NjQ3Yzg2YTQ1MGM3MzIyOGE1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d0c5bcc68538f0b516689b6b21e0a8f49d733638-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ6oT-000000001zg-1s3q
Subject: [Openvpn-devel] [XL] Change in openvpn[master]: Add python scripts
 that demonstrate using the mangement interface
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0577036766677565409=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0577036766677565409==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IFlvlAdUi6Q="; charset=UTF-8

--IFlvlAdUi6Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Mateusz Mazurek=2E

Arne Schwabe has =
posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1859?usp=3Demail )

Change subject: Add python scripts =
that demonstrate using the mangement interface
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 11:

(1 comment)

File sample=
/management/omi_client_protocol=2Epy:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1859/comment/c28d3381_ac232ee6?usp=3Demail :
PS11, Line 29: from sam=
ple=2Emanagement=2Eomi import ConnectionProperties
> Shouldn't this be from=
 omi import ConnectionProperties? Will the current import work?
Acknowledge=
d



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib09bafabf612e9=
501ea757647c86a450c73228a5
Gerrit-Change-Number: 1859
Gerrit-PatchSet: 11
G=
errit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Mateusz M=
azurek
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
G=
errit-Attention: Mateusz Mazurek
Gerrit-Comment-Date: Thu, 03 Dec 2026 13:2=
5:21 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-T=
o: Mateusz Mazurek

--IFlvlAdUi6Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Mateusz Mazurek=2E </p>
<p>Arne Schwabe has posted co=
mments on this change by Arne Schwabe=2E</p><p><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1859?usp=3Demail">View Change</a></p><p>1 comment=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0;"><p>File sample/management/omi_client_protocol=2Epy:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1859/comment/c28d3381_ac232ee6?usp=3Demail">Patch Set #1=
1, Line 29:</a> <code style=3D"font-family:monospace,monospace">from sample=
=2Emanagement=2Eomi import ConnectionProperties</code></p><p><blockquote st=
yle=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Shoul=
dn&#39;t this be from omi import ConnectionProperties? Will the current imp=
ort work?</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">Acknowledged</p></li></ul></li></ul><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1859?usp=3Demai=
l">change 1859</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1859?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: Ib09bafabf612e9501ea757647c86a450c73228a5 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 1859 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 11 </div>
<div style=3D"display:none"> Gerrit-Owner: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: Mateusz Mazurek </div>
<div style=3D"display:none"> Gerrit=
-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Mateusz Mazurek </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Thu, 03 Dec 2026 13:25:21 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: Mateusz Mazurek </div>

</body></html>
--IFlvlAdUi6Q=--


--===============0577036766677565409==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0577036766677565409==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0577036766677565409==--

