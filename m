Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B2D606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hdNfieM5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NRKBwb/2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JB7iZb+n;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SVIc//uk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HVszhAoi9Ac53a1X/TBbaKOcGMAFYkVe1FdE/JAUwSA=; b=hdNfieM5RS8jsEhfmymtF0v05h
	7POQ+6YkHHYL4jil/1mpDi8f5uparmqsLBd6YVvuRtS2c8uae43JyI1UxUyx4pnJFbuXHOFVXdefx
	xPVtZSy8tMCVrHm9Kusi5s4YXeNJ+lZiMXZyTIOiSQf5OCQCTltjiVv0BLbdAckh0ofM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSKQ-00000000585-2RrZ;
	Sat, 26 Dec 2026 14:00:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSKP-0000000057x-1NQg
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NHO7oeX7IGLMNOaFyjHbX7h26oVXp8oZFP1bFfmVkIA=; b=NRKBwb/2AJWkQiWGgFu4rDHCP0
 1uhf1Zrl66FAW1d1p8nUeKqnwYJ9MdZghoVeiLRdHtdFECAi3P7giA1IHW4JsR8PrNqtOErTOzfNO
 bIWkc8wZuaGt7e7umAoTEPPBBb7Heex+JwEi3xakciywTs8XqTo8o/wXBqUjzmZD03N4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NHO7oeX7IGLMNOaFyjHbX7h26oVXp8oZFP1bFfmVkIA=; b=JB7iZb+ns1hsPKQDM3txTEU8YI
 YTGfCDqSVXRFucBxYqKpGg3Y7gPtp5d3lUPMVoNWfVcrTr+Hy41DNS4zrnwxFfylNpdsSOBB1I5F/
 im6fe8S1BoU7wjExzKm5Ja6qPSgULnHw8HoLjZ5RSwoTniPemJhFNyxtdipbmbzXi/Z8=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSKN-000000006Ei-3eg3 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:57 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f152bd44b5so1263955f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293649; x=1798898449; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NHO7oeX7IGLMNOaFyjHbX7h26oVXp8oZFP1bFfmVkIA=;
 b=SVIc//ukOUO1Mh42cFlPUEEabhGALoJLwyTD232un8yWYfF2Jvw1zPkmU7uclTwB2x
 VwYnX6PY+g4z1MoHqJBuS7CVUbYfOIx9k7wSyMgeAoLtlXie0dlfoA4NN6wGLs6UP1DE
 SkCeW3qj2OkGMRqmR7AKdn1gVo55pYrl9hcCCd2B8z303YtriXHxzMEonsiiCXLZooCJ
 QDE0kTq++0taWNp521K/axhcLs8xJyJdFq2+rC7wWQ060n3m/OszgucJkynL1v9mUV4N
 yOqrmqgLAELx5OM7sA5vRLSNBnOmv5ub/KR0ogR1B8yAqvZRlxwgtOURAnFwmHGBp70d
 hOtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293649; x=1798898449;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NHO7oeX7IGLMNOaFyjHbX7h26oVXp8oZFP1bFfmVkIA=;
 b=rq/xrFSuZHecaxc8nXsbioip10lCXIVgCYJyVYMAqLR++e/nsAhdGrv4G42agUiZzD
 sBmA94CbC9P82XUyNUuNddVJVgjzv0cIpsbL8dZl2sR2HeIcbkQMdQlle0+Y5Y71HvRL
 44ERUP5FWwHgl46ucHHKg0XfXY83UzFJfXyA4fEIgiIX/bp0NANBpX459h0LLvyCuoTD
 6uTH82jQisFG/UASdABg5juS92eaudq13psixdWUaQ2433M6o9ouTZJQVkcLJvJl3DKn
 0aTMpCmXX9wfR+3ssK/TZ03jLaypi6sBPMNdidsfC3DoYEJsgOtInI2v5n+68cfWYtDE
 lREQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHkdhRYhRjVOXzOnaVa1fYS/WNb63uxSx/mxgATzVCMpw2jD38wK0FaPM2abHhOxP3lBrO/FhNNhuAdCJkn@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF0U71ber7tKgpfFyqjOW/uekioIvwqSI3zmZehh1DxszbOYpoh
 pOXzXW+A8yDLwJDUWZKzdraalgKAKK3/OMhzwRxXBlaJfXNu7dJfFfrlMljj/8K3IXZbFc3OVCq
 lDN2re+6+wi+dRgYvJK+z28eRLKWnOLb4rFAlJYU523BAo+chEdJ/yJX5FlJJiU7/e3fj
X-Gm-Gg: AZFdTZcWhOdiEqJ+Z+N7FbbSPTsBMfowy3A9SmxALdEdJ3qHX/xSypldiApqe5Q9CD4
 F8XQdkRj0x06+9ceXUmz6PraFdCGEMIdSl2YUilGolJl2TI3Ta+LEXO2sxfY1oHDk/EfeGKLJuL
 8XKL+tTcjZPdLeT5CSjO1kobUO8L/xKYOtTo5rrzGjViqDnUdDe1gCwt4qTVWoQcZ3a3tsA6JnQ
 Xgq7Eu4rCcGkOAx3iGf63IR/qVskR5+dqR+8MX4dHFWaTLfiYI5dhOpDz4LNjo2ZOzX03P+GiNA
 s78gpk0o6k2ACO11zGT+kZMIC5UXNZRGymMmNe4ax9rdwV4CKaLLhYTkbbpu/Czi3EODsRXOVsg
 R0x3203YmG2vRtGROWME7DxUy2m5gq0Ub3BKoKXGTSuaoFXTrzZU5C5w8CJbZwkYIjJ/Vfnk5Lj
 AVR/C2koHHfwEy89fCu5//7hlZzwQUEYMUL2CtRwe7GCw2VyzYCVl10rYdIQSnCsyH8+1hiXKuN
 atRcRt88ttB9mhi84n87JxZ0XaKE/sXa9f1ZQDrisnzSa0unLNB7C92TEz5Qoi4SvNv5enQnb3c
 Rsxyylqc2n2sufF2QqtIQkuQB+IJHGlZbzgALcE4sHWVwJHCOAKHvX1JAWKANGqE9LroER6WpeC
 0NiN351KzDmHSktCHKlR8UqUCmGtrmXj/mY37V9e1YJQD19KodI7yOfAkYhEI2Id3kKxwFuuoXL
 OqeEfVPf0Y2pimrP/ChGOV6DwX6KeCvpOMiL490waTLtsxYNqHCN6CZ3eWDQI=
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id
 ffacd0b85a97d-4f15df54a37mr5427552f8f.17.1798293649127; 
 Sat, 26 Dec 2026 06:00:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef133a58cesm48983064f8f.17.2026.12.26.06.00.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:00:48 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:00:48 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d0f15a55bb8e8467b75a5cea7e5787e528df131
X-Gerrit-Change-Number: 2483
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2483?usp=email>
X-Gerrit-Commit: 8c108a1bde98da8e07e6aa5b610dda6e99ec20c7
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 14:00:48 +0000
In-Reply-To: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
References: <gerrit.1798239500000.I3d0f15a55bb8e8467b75a5cea7e5787e528df131@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjM5NTAwMDAwLkkzZDBmMTVhNTViYjhlODQ2N2I3NWE1Y2VhN2U1Nzg3ZTUyOGRmMTMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ce42d8135bfae37b6dd92a67f6218edf80d13383-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhSKN-000000006Ei-3eg3
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_openssl: don't
 use a partially loaded CRL file
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1087761209644158979=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1087761209644158979==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TVnw8dlebJ8="; charset=UTF-8

--TVnw8dlebJ8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2483?usp=3Demail )

Change subject: ssl_openssl: don't use a partially=
 loaded CRL file
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1:

(1 comment)

File README=2Ewolfssl:

https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2483/comment/8ed81497_42a82ac0?usp=3Demail :
PS1, =
Line 33:  * Rejecting all certificates if the --crl-verify file is damaged,=
 the CRLs
> corrupted/invalid is a more common term than damaged=2E [=E2=80=
=A6]
I'll use "invalid" here and in the other texts=2E But on master, a bui=
ld with wolfSSL doesn't keep the previous CRLs after a reload=2E I tested t=
his with wolfSSL 5=2E9=2E6: if the second of three CRLs in the new file can=
't be parsed, only the first one is used, and certificates that the second =
or third CRL of the previous file had revoked are accepted=2E If the first =
one can't be parsed, all certificates are rejected=2E

How about "If a CRL =
after the first one in the --crl-verify file is invalid, OpenVPN with wolfS=
SL will still use the CRLs before it instead of rejecting all clients=2E"?
=



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3d0f15a55bb8e8=
467b75a5cea7e5787e528df131
Gerrit-Change-Number: 2483
Gerrit-PatchSet: 1
Ge=
rrit-Owner: Nexory <NexoryOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <a=
rne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Comment-Date: Sat, 26 Dec 2026 14:00:48 +0000
Gerrit-HasComments=
: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>

--TVnw8dlebJ8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2483?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
File README=2Ewolfssl:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483/comment/8ed81497_=
42a82ac0?usp=3Demail">Patch Set #1, Line 33:</a> <code style=3D"font-family=
:monospace,monospace"> * Rejecting all certificates if the --crl-verify fil=
e is damaged, the CRLs</code></p><p><blockquote style=3D"border-left: 1px s=
olid #aaa; margin: 10px 0; padding: 0 10px;">corrupted/invalid is a more co=
mmon term than damaged=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">I&#39;ll use &quot;i=
nvalid&quot; here and in the other texts=2E But on master, a build with wol=
fSSL doesn&#39;t keep the previous CRLs after a reload=2E I tested this wit=
h wolfSSL 5=2E9=2E6: if the second of three CRLs in the new file can&#39;t =
be parsed, only the first one is used, and certificates that the second or =
third CRL of the previous file had revoked are accepted=2E If the first one=
 can&#39;t be parsed, all certificates are rejected=2E</p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">How about &quot;=
If a CRL after the first one in the --crl-verify file is invalid, OpenVPN w=
ith wolfSSL will still use the CRLs before it instead of rejecting all clie=
nts=2E&quot;?<br></p></li></ul></li></ul><p>To view, visit <a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail">change 2483</a>=2E =
To unsubscribe, or for help writing mail filters, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsc=
ope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2483?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d0f15a5=
5bb8e8467b75a5cea7e5787e528df131 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2483 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Sat, 26 Dec 2026 14:00:48 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--TVnw8dlebJ8=--


--===============1087761209644158979==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1087761209644158979==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1087761209644158979==--

