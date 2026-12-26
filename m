Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9F6606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 21:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BPQ5AP3V;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=WS2Q+gAF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jDDmIlmM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KOZtz6/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zmIMps0a4LJjUqeiZYRiLsFKqZtPQ+zuvSOzIrWNf/U=; b=BPQ5AP3Vn8gmD/yNq+L3irdzht
	CVtmHxjpCZjwhmY3iFYYchznKS1dWS8pUtX9kyXns4KnUbGA335WZ40EJJqzP5sVV0Eq7VWsudrz0
	BYbUMaNpBXMofVYpgqU+KbEjS+r2adx9ccOmOTUzBJHtzoyltQaHZeQAEpeSIhsoqIns=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhYvP-000000000Yz-3p7r;
	Sat, 26 Dec 2026 21:03:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhYvL-000000000Yq-1FxQ
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 21:03:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FG4JO33p7cSlsEayMF1A6ake/qmzz0qz5ulsnXTwanY=; b=WS2Q+gAFo54/kGmAfCqWYqCDaw
 5hagzHoaTBFoq60P7oZQZsT6+u4KYSEijELplLaYTwH8lcwadgWiVzmp/eEMCrnu2sVx3QvIJx3Jz
 nQhkNxgz/TR2bpcUBzVK/fWgpwlQA7nKu+tGJ7AwCS4qiBYwmbMtVmuUHmqRdfc4bIRc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FG4JO33p7cSlsEayMF1A6ake/qmzz0qz5ulsnXTwanY=; b=jDDmIlmM5dNCx3+BJN0UYvahhS
 tPpOkjJnhj8sozJaHJxvs9mzp0Yg8bzwae561nCVrqebuJiVkEFs8gh98tcWZz+oZsI0hgHp72dwP
 oZVEOaRxS+0IBdAUoeL8dvEj2Aig/0eLZUbYDqS9i4JEuW9gk7r58gcUDHYaCCuz2dNo=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhYvK-0000000018w-0M8H for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 21:03:31 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso2613214f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 13:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798319003; x=1798923803; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FG4JO33p7cSlsEayMF1A6ake/qmzz0qz5ulsnXTwanY=;
 b=KOZtz6/PlRpBe9T5LyUboTHHtX1UHFk+x19BKvl2VeIH+yDAJ3RkNfkjYF23DIg3mt
 6B0BQ/LzoYOyERKass5KH3PqzO0yvEi0FW0uC6hp3ca7a8xDO2pvCVOLJEoMRUIv6lDx
 H7cWShtVOBM8U2F9BPyh/nBiLNK3dIAhMjWTaiBjF1TVvKBWxB6KTAGOkFKY10aAxJWN
 6vzEhjaUYn6n5jjiY4ZFycNCqb0z+fJsLARws27A4CHs8UUPJ8XEg4gae/bYZo6C76Yy
 FZ4nJIXnVTf5A3xsHbmXs5Sbk4vKUqdk+BxMAHvxlsrecLFaPsOhEAK1X52nNyVYEtq3
 Gpxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798319003; x=1798923803;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FG4JO33p7cSlsEayMF1A6ake/qmzz0qz5ulsnXTwanY=;
 b=OzsRFovauuUwyqTJVRNPm3iig8f7Ko0YiCYKW78v4zeJz6Wqinxec+r23VSlU+EW6c
 Dj6ArVLUXwdbZmPp9tiLBVXy8t9asdawWpsiqB8yoI0ugZUllNMsKGJsJCn3pX1QWqzN
 wvforuXV6vF3CDtkA9qbOWAVlOxhsf3nQ9e4gZWsyc4uggN3nT5GQ/eTnqoxe9nEl7GH
 fPkfxNKgNF2Q7MkY2ly3FQ/mIaSPmNk5cpuuT57bI5ZBMZy956gI4oIgDsiqP7jDIvIH
 tu+l4FaXYJ0Vi06x/Vg+JvkshTZLRx6+FSjTqROgjtNB7K9TSeErFja8TPQ+UZrQW0E2
 oG1A==
X-Forwarded-Encrypted: i=1;
 AL+hErGxsNoRotncGN/pCSkVM74HHf7QzlJt0PF4/DagpJ8hXAbBw5NISiWo64+wK08jOYFWlhEcTlBv9xg1PMht@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEu47YKfllfWJ2To/1fCsdtyN2dBG8i/0FAFx8DIyPOc/RSeJxl
 48fDPQnJ8ljBern307m3//5+p2mfe46Bu/qId/e9msTmVqFSyG98eqplnSojfG+xpXd7VhtAduk
 Es6rzn3dLYgPAz0jxrvgASEzpjUm6SweBvveDNh2oSJ0OMMH62MHY5Qb8DOh5D52VTqXw7L0w41
 hLkdygcw==
X-Gm-Gg: AZFdTZc0yBCvzXGb7b3+89D1KDc7ZsxqlBZ+evfWYgFzVR37DYCS72qRAkqUyaCHZn8
 K5oTxX3A6A9gnxwt6co8XdsNUs90ZFGPSW+3NnAHreugHTZ22tuZmDMmd3czx18W0Rw6uHLiPXs
 YQ8kkOpltv4YN8oKDELNsaMUsqrjvBuc/bM+uePKmaj1cjUDZhEPB+Acw6O9r49bLbNnJka3Dq7
 +HlxARjkz+R9Mw4UsrI0xY1n27Yg/ZDnWSgMkJzofrnyurAlGNNCfGP49DJNJBRtOzLj4TcOgNk
 IehsYt8/S+3giUmtL49wEE35HDvwc7DXcUT+ZCMPMPq+tXf6Rq++YMnHlRAnTt9WRrkzvrhaMxA
 H1fhHxD1E3DjgGObKBSpPxh/1kwWGb+LDaIyAcqu0zvv/DCCT+LSGr58NkHIY7V9VaQjawcHokU
 wNHFpwNI+r+QpVmgjqqX45t4G7mEXaMNHrqVUws2MG3tOYPFIfDZ58kUy3LtwkTeiqgpVk38rHp
 wpeIq+GAx6Q7wFvJddh8a7XMzpAUBkWcr3Ih44+LPKSsiFF3xFX8Q893tjrY5nhMJirpJmI99+9
 LQpjYipg8LFndVToRJyjAei396hzlu/N2keliMfTEG/wK2ecBnQXqt4X9QnoZlSUyRVNcjfDTRP
 W+TwfAoVsF0glYk3iJAm10xcteKI0cQrMumtxUAmwSDPqm50XXgygFWxcKh81qYWegbffnMfpFP
 H9/mXRTBWzquhOs0ShVwTthGKauqCAEpMolcJMgI0=
X-Received: by 2002:a05:6000:615:b0:4ef:920d:4d5b with SMTP id
 ffacd0b85a97d-4f0066a8a95mr25107865f8f.32.1798319002517; 
 Sat, 26 Dec 2026 13:03:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm33609531f8f.48.2026.12.26.13.03.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 13:03:22 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 21:03:21 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 21:03:21 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b934451be2c7cbd9af2a88dee803ceacb7d4d89b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhYvK-0000000018w-0M8H
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4323549259469569264=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4323549259469569264==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="U5RGVS+HV+E="; charset=UTF-8

--U5RGVS+HV+E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Marek Zarychta has p=
osted comments on this change by Marek Zarychta=2E ( https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add --ifconfig-tab=
le option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


=
Patch Set 4: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2474?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Ch=
ange-Id: I28d8c43c6c343df6778236e7285826f033f103c2
Gerrit-Change-Number: 24=
74
Gerrit-PatchSet: 4
Gerrit-Owner: Marek Zarychta <zarychtam@plan-b=2Epwst=
e=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Mare=
k Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <=
openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 26 Dec 2026 21:03:21 +0=
000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--U5RGVS+HV+E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Marek Zarychta has posted com=
ments on this change by Marek Zarychta=2E</p><p>Patch set 4:<span style=3D"=
border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;back=
ground-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a></p><ul sty=
le=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d8c43c=
6c343df6778236e7285826f033f103c2 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;zaryc=
htam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=
=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek Zarych=
ta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Comment-Date: Sat, 26 Dec 2026 21:03:21 +0000 </div>
<div style=3D"display=
:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-H=
as-Labels: Yes </div>

</body></html>
--U5RGVS+HV+E=--


--===============4323549259469569264==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4323549259469569264==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4323549259469569264==--

