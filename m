Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A2C606A334
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ezte5I1f;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GJ2sYZQv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NYC0xanI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OR/7UGwx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tdhl8SK6W4EOcYFJjHwf+wi9Yujwrurpkr2QejgM5VE=; b=ezte5I1fTlTtsYCmmkSQ9p9XYW
	HJIe47Dphr76KK2mDvvyVemvyUHH86u6hu6aYi4OXPL1CxJYZGxu9FM8Rkg/RkMxaaeavKTCRPgF1
	muhCPINmsZhtTQImY1jsWgfqcqUX/Y1m9yK/tzh58LvXIP+EfJEJtEgi6tC514iLUAKY=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZTdA-000000004u1-44Mb;
	Fri, 04 Dec 2026 13:47:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZTdA-000000004tv-1I5B
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:47:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AmhsOgqdxrTxJRo6L9lRq2A+meOi8e9jRt1DvnDDJ1I=; b=GJ2sYZQvJmVgs501nFzydVgK52
 OxQ8giZplV6H7P+ADjxiT0yTehtMeM6TWgaJmr7sfrlzjZcbvVwQitmJ7br2heVfSAsEGa9kKidhN
 wV0dwsnEy40CsEi+BNngmZ2UvCr8EVlJwD6c5lRUKWhp/LjGDkR4LJL43FDKuLWI/BEI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AmhsOgqdxrTxJRo6L9lRq2A+meOi8e9jRt1DvnDDJ1I=; b=NYC0xanIwlZ62JQ0M3U0H8F5Ur
 8k3mI/6tzy5uj9gVTDcyjEEvLilRsxBFVxzyvONZglMpP5JaLu2zr21sAE8dm+t74lhE2DSwHcV/Q
 XwXyVgL5GkBh9XN/sEx5Ezfy5G8ezNI5cn1FXZwqSqRy/Vv36jlb9SW5SXGAP3Rcz8SE=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZTd9-000000002hn-2ZKN for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:47:20 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so4788585e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 05:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796392033; x=1796996833; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AmhsOgqdxrTxJRo6L9lRq2A+meOi8e9jRt1DvnDDJ1I=;
 b=OR/7UGwxtIpWhMKtgJkBsXmlJw74OG0dbj2c+DxIDMNagBMqwxnjbRpQsd4wzEDHJB
 i71bsdaYf7eOKmldXGWDeVSQKIzu/1MZZ98cQmcVrpRDipay62Rt8GUIY2lo6rSDagke
 kobIh3HrgBg69sOuVpki5C93YI3NAaz9+b9gjAUy6enJ2jV+iLr1Ku8x2cqIXxdTH8jk
 qBF8gaqBnUBzhtx7a3iFzS3P5O2uIz0YA0GEO+PvP/QCw77elzfGXMpQsTCXJYdM96oZ
 GtH7KsfkEMGhxq+m6ihIN0XYqdb5M36/S19bpexO6ECvWJY/NHXqecGdzp1mRdLfVlRD
 2PlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796392033; x=1796996833;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AmhsOgqdxrTxJRo6L9lRq2A+meOi8e9jRt1DvnDDJ1I=;
 b=Mvza1jw5oc9l2qnwxv59T+0A8g7RcfV5fXkOebYRho9iHWr1JOkDZ9rvFl0/ta/NDC
 AVp/zRtURT43Deb66hLAOa7Zh5iyWmM1DWW22uBgAiIHFCcXVksEXJ8qAzT9JgHngeC7
 +F/Z3JuVl83TAJYsCNLPV9K27SUTZ+j08M2BP6WqewhnSqbT2fh95UlMYpJPvbHoOHXM
 y+JNtf/CsPJW7ovd1xn6lsXmyPpiCzXiA3JuLZhRodb3DL+otuaCTvl3kLi80B90De9R
 ThrLRHEmuuZtPQSKqK4yrPKNZ3EbJGcCPTQkON/ejAZyqOZklfht0xmPCOaqzJ4SCeqD
 SD3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEe54Yc6wYk3+4OLaO8kWoYK2VMiuj955REa/1jseh0pgGo4+ZS1rMKdMxi8e55jFbHHWfP/s4nQXV1P47D@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/nFxfy1qZ5P9sfjgwPDj5pKN61DbAJMxtqSfj12gd83c9ivVcu
 InXHLIgpK4QaD20kwBfl00wYblR1mpxX1GxS2FZ37IIAN/STy1od9+bIloDtOP6Wr0y7c5biHl6
 M0BCieJF9P4uHx5IQh71uUFXq1hhH6Srfm+kMSY3nUPW62FdZSI1UepqZMvvXZHDGEfE8J6ggvO
 vWyoqf/A==
X-Gm-Gg: AZFdTZcre2zG3Nyoh7fsm1i0Ro3XEAPFRxk9IEDs3h0UQOaXZm4UGBXeQhBlGlV8KiO
 KNFLgMMgsaSI+pK7HmNaS1HwxncIIEC5U+o5NoT5ghIy3kvn/sJWnkHceVUP9ZdiE3ZQOlPkxbT
 1LH5jE+CY2OeVTcgjkQJtJvCMan5xH5bVZ2rjuMhOUzMorkHClve2bymrlPBoL/KcuPvHg6MjiI
 nJne0lWJAi+2NGRQCluI8QpNBPG02NQhRczabu38+JiRabv/W+5AwHUo7HgmUGQH3ZwzVudP6TE
 h77A9Z0eLoUuz3/5RGAWB0ZoMoTTysOIAldJ0BiRi1vcu0Y0zwXft+NoWqnvKLu8c0M1Asn3wFw
 Xfl0K4GIJGSvISnq2Gtj+l9KqEr5mtoJeRk08aS1AfehjWx0NA94+pD+GQGWxu+ZGD54kjEja09
 H6JFR7fFRnuf9/MyXrE/plCAjxglOhQQRPSiPJH/ThGirzdVBB4HriLxqVqu4Fbc3PuiMjPDszd
 oouCon4fGjsb2r+Y8C7a9p7oY0VsaWE1Hy1IsOd4I8lg/3mt7W0nbClNODpBrbeokUKTdADi/oI
 i4qDrgPGcxIn/tRLxrsDDy/vscXX/tEJYNs4IEbJoaAnQoKY/JVyefN3kf0dmlmGM+AnBKYu6uw
 I7kJaAobP6BNsWmivSpSMukNeQryaAb1Tdb/vOecJaCQn+goeM+cvk7wr55Tth1pUTiVHuiviwS
 c+zh1WlWBrwdXOIg==
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id
 5b1f17b1804b1-4bbeb8b07ddmr36974685e9.18.1796392032867; 
 Fri, 04 Dec 2026 05:47:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2a0484sm55420335e9.11.2026.12.04.05.47.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:47:12 -0800 (PST)
X-Google-Original-From: "Mateusz Mazurek (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 13:47:10 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 10
X-Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22
X-Gerrit-Change-Number: 1860
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1860?usp=email>
X-Gerrit-Commit: 4c4cef4bf60266eed7395f693bea715892e1e0bc
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 13:47:10 +0000
In-Reply-To: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
References: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzQ1NDE2MDAwLkllMjAyODk3MzdkNTAyYTI1ZWVkYzYwNjc3ZDNjMzUwZGRjM2IzYzIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <67647714af668f39e3a6e426ebef64a4e80fc657-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZTd9-000000002hn-2ZKN
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate using the dpc1 ACC protocol
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Mateusz Mazurek \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Mateusz Mazurek \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1759407573231311278=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1759407573231311278==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="kvX0YpwGsBM="; charset=UTF-8

--kvX0YpwGsBM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici=2E

Mateusz M=
azurek has posted comments on this change by Arne Schwabe=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail )

Change subject: Add pyth=
on scripts that demonstrate using the dpc1 ACC protocol
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 10:

(1 comment)

Fi=
le sample/management/acc_dpc1_server_demo=2Epy:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1860/comment/41893d88_4d261bee?usp=3Demail :
PS9, Line 8=
1:         if kid =3D=3D client=2Epending_dpc_kid:
> Do you actually actual=
ly have an example of an error reply? I never got that from Connect=2E [=E2=
=80=A6]
From my lab: a request without timestamp gets back {"correlation_id=
": "=2E=2E=2E", "ver": "1=2E0", "timestamp": "=2E=2E=2E", "errors": [{"code=
": "general", "message": "JSON_VALIDATION_ERROR: <root> Missing required pr=
operty 'timestamp'=2E"}]}, with no sections at all=2E Same for a numeric ti=
mestamp, ver: "2=2E0" ("Unknown protocol version"), or a missing correlatio=
n_id (comes back as "unknown")=2E A valid request always gets the sections,=
 so you won't hit it with a correct server, but a server-side bug would the=
n pass as compliant=2E

Error with valid request:
 {"antivirus": {"processe=
s": []}, "correlation_id": "bf53e571-=2E=2E=2E", "ver": "1=2E0", "timestamp=
": "=2E=2E=2E","errors": [{"code": "antivirus", "message": "WSC_SERVICE_NOT=
_ACTIVE"}]}



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1860?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: co=
mment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie202=
89737d502a25eedc60677d3c350ddc3b3c22
Gerrit-Change-Number: 1860
Gerrit-Patc=
hSet: 10
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC:=
 Mateusz Mazurek
Gerrit-CC: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf=
 Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Comment-Date: Fri, 04 Dec 2026 13:47:10 +0000
Gerrit-H=
asComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Mateusz Mazurek
=
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--kvX0YpwGsBM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici=2E </p>
<p>Mateusz Mazurek ha=
s posted comments on this change by Arne Schwabe=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>File sample/management/acc_dpc1_server_demo=2Epy:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/41893d88_4d261bee?usp=3Demail">P=
atch Set #9, Line 81:</a> <code style=3D"font-family:monospace,monospace"> =
       if kid =3D=3D client=2Epending_dpc_kid:</code></p><p><blockquote sty=
le=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Do you=
 actually actually have an example of an error reply? I never got that from=
 Connect=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-=
space: pre-wrap; word-wrap: break-word;">From my lab: a request without tim=
estamp gets back {&quot;correlation_id&quot;: &quot;=2E=2E=2E&quot;, &quot;=
ver&quot;: &quot;1=2E0&quot;, &quot;timestamp&quot;: &quot;=2E=2E=2E&quot;,=
 &quot;errors&quot;: [{&quot;code&quot;: &quot;general&quot;, &quot;message=
&quot;: &quot;JSON_VALIDATION_ERROR: &lt;root&gt; Missing required property=
 &#39;timestamp&#39;=2E&quot;}]}, with no sections at all=2E Same for a num=
eric timestamp, ver: &quot;2=2E0&quot; (&quot;Unknown protocol version&quot=
;), or a missing correlation_id (comes back as &quot;unknown&quot;)=2E A va=
lid request always gets the sections, so you won&#39;t hit it with a correc=
t server, but a server-side bug would then pass as compliant=2E</p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">Error with valid request:<br> {&quot;antivirus&quot;: {&quot;processe=
s&quot;: []}, &quot;correlation_id&quot;: &quot;bf53e571-=2E=2E=2E&quot;, &=
quot;ver&quot;: &quot;1=2E0&quot;, &quot;timestamp&quot;: &quot;=2E=2E=2E&q=
uot;,&quot;errors&quot;: [{&quot;code&quot;: &quot;antivirus&quot;, &quot;m=
essage&quot;: &quot;WSC_SERVICE_NOT_ACTIVE&quot;}]}</pre></li></ul></li></u=
l><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
860?usp=3Demail">change 1860</a>=2E To unsubscribe, or for help writing mai=
l filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Ema=
ilMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eo=
rg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1860?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Ch=
ange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comme=
nt </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22 </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 1860 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 10 </div>
<div style=3D"display:none"> Ger=
rit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: Mateusz Mazurek </div>
<div style=3D"display=
:none"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf=
 Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 2026 13:47:10 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: Mateusz Mazurek </div>
<div style=3D"display:none=
"> Comment-In-Reply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--kvX0YpwGsBM=--


--===============1759407573231311278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1759407573231311278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1759407573231311278==--

