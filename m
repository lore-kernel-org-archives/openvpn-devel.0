Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312F3606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QQ8RBxLI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=j57BDeCM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bMg3uKmG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AEbgKCce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=52pratN4RGgIi5cgMm7yylCgNU3ATy9RIN9ggo/dWz8=; b=QQ8RBxLIyHw+wtZAK0w/EM1tY2
	7/fzpV6gH8My2M3uIqmfyEdNVdGSW2zD43SLF6hIDoENHOBV66yw+t7aApTNXWzzJKrGpzF4XK9gv
	wU1JnMsIfpF/dCki3b71uu5kxEJIHzpDoHTT1fpdyiwc0eunkfclsuZNYUo5Um6WH2DU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgLhP-000000000XW-47mC;
	Wed, 23 Dec 2026 12:44:07 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgLhO-000000000XP-2CLM
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:44:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JCBxGH4T7uqEHFlcxXNu/qUpVVwsSn1egHaqP2r8unk=; b=j57BDeCMUryoL5Ut81KFVKz3Q0
 NBp/uFS0crSy2mmrMFI3LHz8JW22Gsh5q64IXMDXjpGDdF0UpKJIQETF6yUxT44ydOAZl+GeWC6bD
 I5awaFgysd8fWv0NLKPwkpBCgqCv3v2lX0EHPlX0cKyE3omU8/Qce/aTwtGs4fTamLcQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JCBxGH4T7uqEHFlcxXNu/qUpVVwsSn1egHaqP2r8unk=; b=bMg3uKmGLRcebztX8fqZVlREBw
 TGr4Sv4Ie+tiQ8O8MN8mDweI/zZqIliUhA89YTbmaD4GYCmsCoqi8bOs5GaeQHF05YFyRbhy0baxT
 X/WJuuobwXd5DE5R9tAUkmB7SO9B7eJeBwxG2WsYyuDk9yLX3FtF6CTyAv9oSRTo/nFU=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgLhM-000000006EK-3m8G for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 12:44:06 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdb10988eeso15029395e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 04:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798029838; x=1798634638; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JCBxGH4T7uqEHFlcxXNu/qUpVVwsSn1egHaqP2r8unk=;
 b=AEbgKCcepgWyQgffNzro5aa9BgjvYgBWG4x+oEwFcC5I9wg2vPadONVyUolb4ow1+4
 Zsv/t0Cpsh6W2CChrp5NQStstEyRgtIObPF0AHyLFA1V3HjD5c37qsQF9E5v0ub9sNmq
 jv4J6zCkFpNb0UZWA3HVch8pvq2o9UabFwNnzD/Vi8DQU/HLXRfGYli1tQyo1a7KKkmk
 Y0N/1OCzF5Qn5qCvdP6ixsfgI/IpyLDm7MwAwQkiDGyIT7VaT2iQUjOoiN3HycRCEvIl
 rrE867d+XkgsnG65goRnsPpoEv2ZCTTej0AK8NG6s7+3zzqpCRnjMuJluDtsCL0Hw6O8
 qgaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798029838; x=1798634638;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JCBxGH4T7uqEHFlcxXNu/qUpVVwsSn1egHaqP2r8unk=;
 b=DKNryZFCCzrolK9rchfgzZqKx921PiMJYKvn2uV9hbG3H+9u8AGjjACo1B96roraWd
 GU0QVPz9PwKMIzW/ZazLoirqKuJTheNgp4M1ACsEIv6CxrZ9Ey5yTMo8Pwl0Ownasnwc
 F0oxmZSeWyzNi+DbBOJcPjlaX0RMoiGdNnDBQZxCn+swZyLobrayvByUhlk+k2vW/5To
 CYwWD+NUaQJfsl1N3DOAh3L4D/FooBDkbi7hhCjlW4lxZQ2MFvMdJ8OvI9izYyM3pgE5
 5XD6uE0LFjbEoAqCzE/aLZXJHfq3SR/cRjvi3e7jiovcWUVBVuacBhOpkfYf9bEYHxhJ
 LrNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEOEaOuTD8IcYM0Ha9V1QqDv98NsEg1VjPmA8Fphr56+wBCsJeso55BHiHsYYYT96IXrx0mPO127PfbjBG0@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHTFNHSmlgeSSImAj7hwZgbOlecmublMb2MQXLjzW9dcjByzvDr
 UsbGQGBEhwY5qq8fw2v5J2lGr7wMNlJaz2mHB0wIxSwpD/5kjd7tAFMw8Ga4SwlmeJwkkIvNjBo
 TfZtJ19Am/k/0nuxZMB6t6TzmSGxJhgIUiOpJ/14JFR2bh+7Y5qGqQ8jo2FPp5fiVU4ksHlhJ/l
 UeChdAhA==
X-Gm-Gg: AZFdTZfVTFexEe9KVPv1fBZfQa8iuWAowXNimY8kg6PRRHSLOnPV7wXEhl9ghtw8bJ5
 EQyFycrawCtYHi85sYVjMEjYrLdgV0eRiGTA5QxuwSYTC0AzGsjufRLcnaFiYIk3Vz6HNzFUPak
 fa5VFj4IiapOnIn3eiramNgTQClv1YFx1LK8F9GkLpjv0ZfUTDEx0ekJr+gPuIBDuF5H1y4GJ8m
 PyQvdYX0ERg0KFRKeoUc/HxTktAl96QVUzJhKv1KdeWbgXcqnGBwyGluF3AhqV/WoCPOFcfluMp
 7XM9cVysvjB/XjVRIGGNke39A2bJPpz9NSmDI58byGPcNTvMsE16YhOeuW5gMN1LzrAMFAIMEEX
 knhqqA5cdZrbBYmbwvS/4gTYaeyYvtH5X8WyoxvanGzvp3VCFn2K0fn9gwjyoE0NTFkEvBJkMz1
 rICluzy2FuH+IDtv4OfhrdqrkdOgOZtdMzboUtYPUEghn6AHjA21mBhVhQ6W8QPk0nR7IT6Ofn9
 6E+HSG7WVZ0K/B9Y6mFgalBHgX/sDI8+KSlCR1skd+jclFjbLS5AcAi6n8M94iM6EjI0NJYfmll
 lybhmmxawt3Fd8TdfaamoUY8fY6r/godBWTOd1YIqjY9445gIV90xSInPKxOpPvwRDND7FHaF6Q
 XQUlyJiQT9E9DA1WGI6EQkVGTiW4afiO3hYk+yDhdhECNRJYPN4pUJhAKSEqENljYTy9UroYcRY
 gkVGtfZaIR+8rPlEsoIIhFZXTL5pkLSY+voEJOhoo=
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id
 5b1f17b1804b1-4bdcf8bea84mr110659565e9.8.1798029838251; 
 Wed, 23 Dec 2026 04:43:58 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm380774245e9.13.2026.12.23.04.43.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:43:57 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 12:43:56 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 406a2242b1d2f565007130fac1cd80996e50af21
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 12:43:56 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <efd9714060e23dbc67f2cbbec74641c747ac9f36-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgLhM-000000006EK-3m8G
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8419691237848701814=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8419691237848701814==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="TzXTBQMNp2s="; charset=UTF-8

--TzXTBQMNp2s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5: Build-Request+1 C=
ode-Review-1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2448?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: co=
mment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b3=
3fb29ea91fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-Patc=
hSet: 5
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert=
@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2026 =
12:43:56 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--TzXTBQMNp2s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 5:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span><span style=3D"border-ra=
dius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-co=
lor: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><ul style=3D"l=
ist-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">change 2448</a>=2E To uns=
ubscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: I69b33fb29ea91fa0=
10430de3ae357608fc780ac1 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2448 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: W=
ed, 23 Dec 2026 12:43:56 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--TzXTBQMNp2s=--


--===============8419691237848701814==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8419691237848701814==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8419691237848701814==--

