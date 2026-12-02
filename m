Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF6606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ALYHpPbd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=coFTdpBi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mvkDagxi;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IrvFMAGa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o3fh0rRyl0e5wUprJt+x4AVDJwa/6xXRwl4ySSZ1fUo=; b=ALYHpPbdllY+om4C9vrAMur/T/
	dhW/q9uwZEuP9leF5ZMPZk6iRnJyIXfsSO16DK2EZULq9XnfqylFUKZ7WsfXb5pnopH/Axjv6nYGP
	SQ9NHmWtpcuSvPjazZAcPAK9lam3QQ69HApwTXWJaF8SVRSLf7bG1LW+Mtn+f2yaXZaE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYgET-000000001qp-3eZt;
	Wed, 02 Dec 2026 09:02:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYgES-000000001qj-3Nt1
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 09:02:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ia+TnQv8tE+p/zpevEfthZCDAtC4oQIGJhPc+k+bfVk=; b=coFTdpBiw+irB43KQ4KX0/dxMZ
 nr6fjkAuKO9cu3HHDURJLpTngMCW6znxUKTfb8WWsGJV8tJSzOz/WHCFJqLtnyOuEAwhFd/mDfFUx
 p/a7GBqYM5aqY1F0Lk9br2LxM/6EaU+OXUCcqN+x/rDHLnp1hapDFYbyrS4LEQyPohac=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ia+TnQv8tE+p/zpevEfthZCDAtC4oQIGJhPc+k+bfVk=; b=mvkDagxid++3v4fVapr4rKp3OS
 xz8gBAifvJnqORBO+CFBL6zuaxgZ0cDlkboP6DT4CeyED+WVXKOWj+PBvOoWOwfSe5YQ9g3U9Xkxn
 JSaH7pehPufwvXn+wVhdCOMymcwJrJ2Vf0XCMBTySRf3oDHe/9sQBGgb4L5ic3dmVmjY=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYgEO-000000008SG-2xwr for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 09:02:32 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so121946195e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 01:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796202142; x=1796806942; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ia+TnQv8tE+p/zpevEfthZCDAtC4oQIGJhPc+k+bfVk=;
 b=IrvFMAGaRdRLi1AGI1IbINVnu9XNdlCdetL3EKDIxHc9++fA1nY8v8E+QBoAb0nhPZ
 gKXRxDJkoXMvjXxaJNz/vUX9zylXhScgSrtQDWkMw33RFfNYQ6ggn2AFHf8uvDxJg+IZ
 YXcKst1Oz2GB9du8H1Dphih4hgFYhpqqqou5X2cdQvTyH9sH1R7wWhn+Vue9CdAm2HuQ
 KXKgeNxZINCATFGWxqwnhQGKJsyYmdmMNxfzrPwo/F//tysgLcwg33M8JlFRZfBaG3fC
 MOhE/KJZ3l2Ok4SJftcAkYb2rN9xF0d+9qrfBEcETL5gbWqf7hlmWlLwLMuZmWHqGOdG
 6evQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796202142; x=1796806942;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ia+TnQv8tE+p/zpevEfthZCDAtC4oQIGJhPc+k+bfVk=;
 b=JIeXgghTrsyJ2f4CkaCjS5kXHAKW/8Xv1xCS0L9Qr6fZnh7Yfzg7NHPqxTZS+YoBpJ
 VGcZOj0e0/kQZGGdu+FN0ozi4Pd8qOT74Fs4LEs++BV8oVDQ1I5OCpp5bGPIODYZzoxY
 mufN/5rS+pcCwKXnTBXvm9RLI5Xc+N6JtCHW/dlL2JQ2bse9Eg0Zh19zF4SYu/Di+7/u
 GcHEj5S8mdJI+xgDV5aPjyblFILLddxqS4VEs7eN4SHI06J84BZOAmXIJ9VL31ZAdwMN
 ujQ/uYjw1v5KidlNN80KVvXYUSd3hp7It8fa4Hs7a9xlKmXRcupMz5evi6jbVndeEtyS
 YbuA==
X-Forwarded-Encrypted: i=1;
 AL+hErGJvdqqYDimFW9gtmgDUFk13ZP3QTfY/GO/dLHBqQp7ulWAV6ZNsGwKujzPuM0YAuDb76AGf5+PHUhs0llM@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+wlseAfsWbCMgHEpqLsMFp9db9eqcTUUo6LveTlhyudfBWDaMD
 thGhGReGP14fakRuEzWR0RTBbrPiHnyT/dCoQYl1Mext4rFu59+MrfFl6LyKDTl2P7W+M8UQ5hs
 Hpba8N3FrP48NZ4uCv9vZF2ow3JEsbXSwLZMMT0OE1OPXByH5IN7uL3nRUYZeIJICa9P5
X-Gm-Gg: AZFdTZd0qlWDaPMLK4TV9/hnygoNJuR+9mKZCo9fqmZ4hg+n49ymMTo68hy0akqYAY7
 cj5zzLq0NEQGcg5bJPGroUL4qcE5FBasIcS48a1eMdPMNkCUP/oISn1cs4qZ0cYgMrP5a/Vj6Gm
 JMVM+kdNdHRsQSeen9BFViV6V205CLb7rAB3axNDAsbWxqs1uF8yis710hPp0jzEAmrpA1Jc9+A
 LDNoIISuMwIB4CW2Z8vmmUUTKd4LuIHv3HSiru6oKUN7DKnw5wkm16/RSSuRHEfUIrqimp8WYYP
 hp6Jt+twlFOmzoSc690EdQjJuKdOCeBSvOxD2rwYVeELV33/J/YLLnAmQxnxAVdx03xRLhlk9m1
 HeDTxP0/AX3sRcOr3z9azI91qSyEXUZjxTh3XEQJNa1H5IjxpghPn79Pcn/kmChB6iSWeeDpw6h
 ynvjcRwbd00RZCUkuUnxAbB7sZ3AXaAcVgIzhoZlUOUdvJ3QK+QlqlhSN0Et4+/NMubei3BF2SZ
 P0aZBaPhpi241aA2X2ed0IraKWMoupxbYplRR5bwKLLVbdmh76xkap/yAR69P93WcUSIPfz1ovT
 0pBitn5p7GbXuS3i9NFneClCjeO0/y5F/9nEdazxIyENOIJAym/ptqUJRVeyj11ZtZuV1a62Yzv
 PBi1un8mdvmTOOUCR01owR8G4vHJKvUNN5zKVWxlx446qeTs3Q4R9rwvbX526YdYLEuNmxq9IeM
 bHrfraZlj1Yk056g==
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id
 5b1f17b1804b1-4bb8894283emr789005535e9.35.1796202140241; 
 Wed, 02 Dec 2026 01:02:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1250023435e9.11.2026.12.02.01.02.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:02:19 -0800 (PST)
X-Google-Original-From: "Mateusz Mazurek (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 09:02:18 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22
X-Gerrit-Change-Number: 1860
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1860?usp=email>
X-Gerrit-Commit: 7f025ccb993f974b4c2c82efd5fd1253f4a957b9
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 09:02:18 +0000
In-Reply-To: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
References: <gerrit.1787345416000.Ie20289737d502a25eedc60677d3c350ddc3b3c22@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzQ1NDE2MDAwLkllMjAyODk3MzdkNTAyYTI1ZWVkYzYwNjc3ZDNjMzUwZGRjM2IzYzIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7ebda3503bf610977a1dd01855601144beb67a1f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYgEO-000000008SG-2xwr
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
Content-Type: multipart/mixed; boundary="===============0904996797224154249=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0904996797224154249==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gFjCo7owxmI="; charset=UTF-8

--gFjCo7owxmI=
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


Patch Set 9:

(1 comment)

Fil=
e sample/management/acc_dpc1_server_demo=2Epy:

https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1860/comment/4fcd4027_b1cfed6f?usp=3Demail :
PS4, Line 123:=
         dpc_cmd =3D {"dpc_request": {"ver": "1=2E0", "correlation_id": "n/=
a", "timestamp": "yesterday", "client_info": True,
> I am sure if we have a=
 fixed format for these or if the format is actually correctly standardised=
 ac [=E2=80=A6]
correlation_id: no fixed format is enforced (any string wor=
ks, e=2Eg=2E 'n/a')=2E timestamp: the only check is the type=2E It must be =
a string, and an integer is rejected=2E Connect itself sends it as 'Wed Jul=
 15 18:25:14=2E098 2026'=2E



-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1860?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit=
-Change-Id: Ie20289737d502a25eedc60677d3c350ddc3b3c22
Gerrit-Change-Number:=
 1860
Gerrit-PatchSet: 9
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-CC: Mateusz Mazurek
Gerrit-CC: Ralf Lici <ralf@mandelbit=2Ec=
om>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 02 Dec 2026 09:02=
:18 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To=
: Mateusz Mazurek
Comment-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--gFjCo7owxmI=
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
t=2Eopenvpn=2Enet/c/openvpn/+/1860/comment/4fcd4027_b1cfed6f?usp=3Demail">P=
atch Set #4, Line 123:</a> <code style=3D"font-family:monospace,monospace">=
        dpc_cmd =3D {&quot;dpc_request&quot;: {&quot;ver&quot;: &quot;1=2E0=
&quot;, &quot;correlation_id&quot;: &quot;n/a&quot;, &quot;timestamp&quot;:=
 &quot;yesterday&quot;, &quot;client_info&quot;: True,</code></p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">I am sure if we have a fixed format for these or if the format is actuall=
y correctly standardised ac [=E2=80=A6]</blockquote></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">correlation_id: no=
 fixed format is enforced (any string works, e=2Eg=2E &#39;n/a&#39;)=2E tim=
estamp: the only check is the type=2E It must be a string, and an integer i=
s rejected=2E Connect itself sends it as &#39;Wed Jul 15 18:25:14=2E098 202=
6&#39;=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail">change 1860</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1860?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie20289737d502a25=
eedc60677d3c350ddc3b3c22 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 1860 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 9 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Mateusz Mazu=
rek </div>
<div style=3D"display:none"> Gerrit-CC: Ralf Lici &lt;ralf@mande=
lbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date:=
 Wed, 02 Dec 2026 09:02:18 +0000 </div>
<div style=3D"display:none"> Gerrit=
-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No=
 </div>
<div style=3D"display:none"> Comment-In-Reply-To: Mateusz Mazurek <=
/div>
<div style=3D"display:none"> Comment-In-Reply-To: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--gFjCo7owxmI=--


--===============0904996797224154249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0904996797224154249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0904996797224154249==--

