Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F93606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HOapeeym;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NwLCfh8t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I31+Szds;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=NzBUmSho
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5CGd4XAUGEkKNfOA+1trw8dVQ7FXPvA13+tQSYJshJY=; b=HOapeeymLWxTdPzR6lj1RF2DJM
	NHvSlwx7ZMZp7SGEa6NgrWPRy+hYN8WO38ZTnaJhtsBNy19r3Jm8koC7cx5aQlqeQ3VmP0IxQgvY0
	i5XoaiOnRiQ0vVo2Nk7rl00vcTVtg8d2ILEOSQzG+zqcnKguCCfqEXi+Zp9w3UbWS0lc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYUdl-000000003Xg-3UnJ;
	Tue, 01 Dec 2026 20:39:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYUdj-000000003XZ-1abR
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 20:39:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=swgk6Oup7wM8WVMa2Cx0XuXFcHLM6nC7juHkzbR9XuI=; b=NwLCfh8t/T0KZHNs2EC65Nzm3w
 9YwUclonKXjKNyAFqgHnu/Pym343YH0q6m4sW+pFgWGyjoJDGVgg30geOf4dc8R8GqL5Wx5McHT8U
 0F/Emjv95P7kS+7QbSfC4jBiS1g/3kQdTU8mMhmwr6Lp1DxlfEIAGYXLPVidgDgRpEWg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=swgk6Oup7wM8WVMa2Cx0XuXFcHLM6nC7juHkzbR9XuI=; b=I31+Szds1AEzxExKbbX37gP2Rb
 FH8TmSC+vtqEmLjfeTW5XgKM4AjV7A1E86oho6X3ei38++0VDA1Gm3KwSvFttOGp9tRvTwwKiVoba
 5aYOpMpRc+mE3taCw5hvjBubTF7wRgAyR5L4q5IvaJb5DAmk7nigZMo/X06km1n+Qw2A=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYUdi-000000000wa-0WZN for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 20:39:50 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so62101965e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 12:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796157583; x=1796762383; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=swgk6Oup7wM8WVMa2Cx0XuXFcHLM6nC7juHkzbR9XuI=;
 b=NzBUmSho4v6ACRB1cb4+hCMhLTTp1ymQ98CpJqqYA0ijC5dR78frA1Y02yjE4biLBV
 JghvrNDrOmYWJlbdE+EYMHRxb6Ec5+K2RSn0a30PPO8H9rhk3KrmFrtTJoEzNfJsnoJn
 Rbc4QOA2kz+Wf1jIgah8J/vy1oHhl+FhZrGwgSmW/dt931WRiEc/5aFQojLqdI7eIhMM
 t+jg1r7WWPGURtsISRJerE9g5/p9VXeR+ULomJSKdy++eLJPqaOmaOp+kQYmTlTPW/87
 /eDtjGT9DLdTUOtSpzuFAa0fSNS2F1EqoPnAM8Bpyb6IK8T0NJGlJ5h7OuJUwuKUWFwJ
 I3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796157583; x=1796762383;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=swgk6Oup7wM8WVMa2Cx0XuXFcHLM6nC7juHkzbR9XuI=;
 b=wJ+MKjgKWo1FmJJwRAN4cWkg53u76dAyPzjzcGXyBUC71pun3Ax5VkwC4zwArlPAY5
 sk3l10Y/S8myeQzYt/cEt44QMWT/P8Oe4c/oN43/AHji0fD/5nb7qGRUAIHM0/Hr/LpY
 lcQ0WjiHsAmYZBCfxY3E0pLEErBe2y5t3H1Of0zzDGaIBeqc/WBJ+Z32/KD2I6ZqIoIT
 RZM2fe2p72eDAeAZepDttvOvSRYMIEmglAthGAqJegEibtKl/TN66zQ1/+pCpgnBLyjM
 /bMvHncBmOMHs2QJ0jO7wQ1wBg/WSEKQid/cAIYkOAmlIBVDqCzd6RdfI9ujJfTXshJh
 zoxg==
X-Forwarded-Encrypted: i=1;
 AL+hErEEbuw0H2BdB7nG0Mtyb9CkZKR7a/xjRANF08y1YMcTuMs9SbTW+YnzUb0C8KrdGX73fiHyAmgnAHSOMiMX@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/1sWjaRfHsRCyEqDA1xnrM34P/872oy4CX3d6GmtYLsEoeA/q4
 ezI+By6xv2IN+kBmvd0cAELcZhFkcgqWlS4SCGwPKAiaH82ZsAOqMVoaMtNHrVG8HSKmn3rvqrb
 7W0DJN3102Kj28NXFLkpsl/csSowJGB8bgRXmxRgl/fS7El5QHKSPviht10GJ59xkrL9I
X-Gm-Gg: AZFdTZdfDGaoWjJpfb2lHuR8NyP0IUIee3fFGoB0QjeH7S2VXIQZ8XMElpiONF1LgvM
 gR3JPpe2pv7fZzffpaIV6LKxzvrlqP9M6C52p1P73oGHlR7egXx7DI8SAHfnnVcy+zgM/hAiICa
 e5vf+oCvfegIrMj4qJ4tA7adByyroc/21sjegEdYgmVm1hCbKdC8iznSHWD2RB4Rl382LnKAZUk
 SPZGk4QQDc+DRVMK6twbxZ5FXLwEmeV8NoQhuEaDVwByWsRHXU7tmnVAqWuUt1IbDdq6+Ta4v4Y
 L6Bc1wJvubDRaWC15cYfM3SKwkgLfRp0uJWQ+NYgVjqmHdf7cM+sYuIeB7XsGTJxZIiSceu35tG
 4eOwDemP3AV8Wei+SRKkqieypx9np0uUHU2KrdK5WvLtkEU9EnxL+s/wqIEEGV0wy8ueliSuFs6
 zvcksDGkuTaIHLKOe74zpOeKh7ddAlMfkf51VqDlOqJQkdty+MfLSLpCTFiCxiKdYV0m0CCPm0T
 cO/ihNQ3OPhuDoojnOsUl3o01C1oRur5pDll8ZjUUm7Exe2KoyZY2NyIaoHGf8biqxCr1Yo7fr+
 al2tpq9eemlsCsh6ZHYg8/9PlL+XIO0jKnTqQP/ufJmP9L64zZ0V9YEgu/wRYLGWfaeLS4UZMYJ
 8IqeAMOEmY34MipC6MZIjjBrp0eHWKzLWb7FQ7MNtpOLu0nSQfmFeoSkXlSVo2Jl+M/dlHSH38d
 fJUZ6ipO4DfS5mjHUmj+q0YohOZyoBPAxZqTQk
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id
 5b1f17b1804b1-4bb88813444mr876725095e9.27.1796157583400; 
 Tue, 01 Dec 2026 12:39:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm1100768245e9.12.2026.12.01.12.39.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:39:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 20:39:41 +0000
To: Marvin Wunderlich <opidopiopi@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: 382bf29416a23eaff8d3d2a4c4eb37522ccfa7ba
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 20:39:41 +0000
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <26bf2628952a58433f34492e2149fd8e448524c6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYUdi-000000000wa-0WZN
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 opidopiopi@gmail.com, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com, yura.uddr@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3453309971270097240=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3453309971270097240==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9u/r/8TFcoA="; charset=UTF-8

--9u/r/8TFcoA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Marv=
in Wunderlich, Selva Nair, Yuriy Darnobyt=2E

Gert Doering has posted comme=
nts on this change by Marvin Wunderlich=2E ( https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2148?usp=3Demail )

Change subject: Implement multiline respon=
ses for pkcs11-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 9: Build-Request+1

(1 comment)

Patchset:

PS9: 
=
build!



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/214=
8?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I09e55085c=
de6dbc0040e111a42128527d59832b8
Gerrit-Change-Number: 2148
Gerrit-PatchSet:=
 9
Gerrit-Owner: Marvin Wunderlich <opidopiopi@gmail=2Ecom>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-=
CC: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Selva Nair <selva=2E=
nair@gmail=2Ecom>
Gerrit-Attention: Marvin Wunderlich <opidopiopi@gmail=2Ec=
om>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atte=
ntion: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Attention: Yuriy =
Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-Comment-Date: Tue, 01 Dec 2026 20=
:39:41 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--9u/r/8TFcoA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Marvin Wunderlich, S=
elva Nair, Yuriy Darnobyt=2E </p>
<p>Gert Doering has posted comments on th=
is change by Marvin Wunderlich=2E</p><p>Patch set 9:<span style=3D"border-r=
adius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-c=
olor: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2148?usp=3Demail">View Change</a></p><p>1 comment:=
</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pad=
ding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?tab=3Dcomments&am=
p;usp=3Demail">Patch Set #9:</a> </p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">build!</p></li></ul></li></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=
=3Demail">change 2148</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2148?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2148 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 9 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Marvin Wunderlich &lt;opidopiopi@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Yuriy Darnobyt &lt;yura=
=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Selva Nair &lt;selva=2Enair@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Marvin Wunderli=
ch &lt;opidopiopi@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichten=
held=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Yuriy =
Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Comment-Date: Tue, 01 Dec 2026 20:39:41 +0000 </div>
<div style=3D=
"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none">=
 Gerrit-Has-Labels: Yes </div>

</body></html>
--9u/r/8TFcoA=--


--===============3453309971270097240==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3453309971270097240==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3453309971270097240==--

