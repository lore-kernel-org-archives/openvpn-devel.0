Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101F2606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=flygZph5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kK/Z/49o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Zxj4PsYm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FRf1o1k/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EPSHWHr5N2taSmqNZTMcN9K44RR8oE4zQVQW0LMAE9c=; b=flygZph5V84oq46oTnFskxFXsp
	YwMp6cNFNeMLEZL9YAAjaatpztVeH3D6f2Gwm11gF+rP81jPKOyIQH4OFxPId69FS8TjCSuoKEx2H
	xpgpchJRi4dJ2+tw1EykjB61Vs8YeRAh/erBOeNIPV65ONIh+kN9HG7nqCcxmHXineZ4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgMva-000000001sh-098q;
	Wed, 23 Dec 2026 14:02:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgMvY-000000001sa-1HNU
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:02:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S68iuZykEzXCDvUy6hX4Oi8BsORNBGmCLkKvfiljvsI=; b=kK/Z/49oz+hZ1dUqmUx/IIl77D
 7g97PDpGYCTVANHce8zfFPYiroWKHLf311HD/WlU1gULGWgtuE8c68L12KwTkSdXynwgibiBpEt3U
 Zg2tO+KNv+3VL5DvXeZ+bcpITm/D1qJUUlpZiRp5L+/PGvQKsXWRgisTLQLchhPANc28=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S68iuZykEzXCDvUy6hX4Oi8BsORNBGmCLkKvfiljvsI=; b=Zxj4PsYm4ZcnLZJMUXVsk8KJph
 YnNRlxQzAY0qhvykPJwsloO9OgrxKrWNx2PIzTeq7rHeksA7N7JFcJPdXVkfVQBau3TsXgCxZE9OW
 fhHGIIqzteYCbMrrU5Aue1KAvNjKjNIJSIFeSYWncdWcFoK3+ktDG7z9vYQzD0w9SaX8=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgMvV-000000008Ur-2xha for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 14:02:48 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so1251120f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 06:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798034559; x=1798639359; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=S68iuZykEzXCDvUy6hX4Oi8BsORNBGmCLkKvfiljvsI=;
 b=FRf1o1k/oZKArvhHUOygeAhc4Kx1df3TffcbLOTKoPb+wprK4q9XciAfS0eJZCW93A
 NdZBirIgvGCWldf5eEY5Sfn/8ksaETyrGzJXTEdMNhLe+QcsTlibPE9e66vXiEFl8uu2
 wVPqqKHVgZwKEDXe8QcvmVvSE1ke035B0uK6ryxkzo+YoH483n8gb6gnE50y4yb/JzRt
 F+zkBzMGCmBEuiJ0FhqWziFhLsdDxkeZWAbMgWZtBv8W5eU3PpKzyIC1gGOgGiTGw4GJ
 K6CCsb3ULFM7Inma0BAdjgUr0d98MFdToWJS412jWiqc2ah9xGCkz9BakMOiRNX4W0bl
 a3MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798034559; x=1798639359;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=S68iuZykEzXCDvUy6hX4Oi8BsORNBGmCLkKvfiljvsI=;
 b=eb8O/dQSYbDDhTEoQG2QtzTxYViaWpXT52jbYvIFYyAzch78+2XvFeP5yWX+NX0kI2
 4Ucw56FghpMBgXH8a9tlZLExDS2dtyGT+RbpcmPU7KYH5tHO9cF3v8N1xFS6r8E85jb3
 vCOkT9pdCoulGxXCYwYV437EVaZo4I1k9HZYGBoYpZFdK0O7j5bet6FYqJApQAiP/viG
 jY6Qz5NLJq59qIGbRomsxRQAxL9huSAaaBu9HW0gJxYnZYMhfIWplHs7UrO5Xfsfsbo6
 RfWvbnc5lwPCiTigt8iMGbIHM2A44e7N3VYKxIqo3Au0XdWY/h8N510YIXEAdxtZ8R8W
 bLyg==
X-Gm-Message-State: AB4q+uGT0OhDXZlMYQOtdjcYxGyXjqsIvqRVmkcfxt8r/QaAsrgDe9kF
 UPCg1JL6E1H/TnbH12/98v+oGbJAlPTC/v2D4rPP0vtQ5TCy97nuPEryK1C89SUKseqkOkzaWJn
 a8x600O9oOGpcy4pvM+skdxBnGvjZ86g9myIWsDuaYNagBjtrKr7YiI56gP9aykOLk1X/
X-Gm-Gg: AZFdTZej9EvNCYi4YQrbIP2BlBMNRo1aHREDrFXJtELV3RhoMzuBWEBKlg6eYKaBqfX
 IbUp6ozARQYE2uf6aGn0lCsQP8APBcZB7G+iX5D4mKnnM4ebWurpKwstMAvroba6eA7LT3FVCi7
 eaBYRDDNAdPoEHVIXcDF4bl0ZLhyeqFL3xrCaE9ochQylKxrzYyBlc+L0dk8h0PSqpWt4+RJi/y
 78zOzEEkSTRgadi9SmTsEOjl+hb2KQJnsvAV6Xcx0o9UR4S3z0mIN51rmyY+HhDSisrTWZjPanV
 A+lRUwmHlCOu/H+CO3aMU2XAyrqcFTo1emIOZ8lfjGWDw0xwOzlawrQF/4CahKW4z7O4Q6URM33
 fMFtQE6cW+pCJnHzS8xO93kp9er+AuzFWPtigh9WGnIPpuaO3pY/elu2U5KUiAToLohjB84M8wK
 J0E6c/uQOsH4+x/vWM4nY7aalIi6w1DuC1qEJg9lDW7J1eXxGrGfhnwzKK/tGtYusN+dm+PUwWQ
 oTjUuIkyjE7dmXjRmS6IzpOy4zyeaCx1rj9JFlKGcFPFOpyKVVLCKhhsj9MyBT01gW1Aoav6/eW
 yu9WG7DevWIjVSzswOewXz2Ba/KEcSqM1X4UN8pF3Ce/FIu/LFmTz91+yzvXEFp9X40IbuH8O5H
 MQlMOF4XeoCEavOodIxiCpZidVmTjXqmEe40DBkoXRdTTJHxQbMgazajxufP+qLSu2UExSKcBD8
 qtqjgNsDsy+8o/8OXNE83SyaiX+PXk+YqTHQl5/g4s
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id
 ffacd0b85a97d-4f00e1e75ffmr12589269f8f.54.1798034558670; 
 Wed, 23 Dec 2026 06:02:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f01653ea71sm11578585f8f.13.2026.12.23.06.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:02:38 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 14:02:37 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 3e2d494dfce3f7b6080a9ad0f1ab99495a787488
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 14:02:37 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ba7607bfd7c4365c0c83697de488733a4379486a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgMvV-000000008Ur-2xha
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unisgned for netbits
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8290736273331387091=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8290736273331387091==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="bt6Kjg2MCFU="; charset=UTF-8

--bt6Kjg2MCFU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

R=C4=83zvan Cojocaru=
 has posted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject: Fix argv_print=
f parameters to correctly use unisgned for netbits
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+1

(1 comme=
nt)

Patchset:

PS1: 
Change looks good=2E The same r6->netbits with %d is =
also in the Solaris, OpenBSD, NetBSD, AIX and Haiku branches (add and delet=
e)=2E Maybe fix those here too, or mention macOS in the subject?

Commit me=
ssage: Signed-off-by is missing, "unisgned" -> "unsigned", "instead %u" -> =
"instead of %u"=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2472?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit-Change-Number: 2472
Gerr=
it-PatchSet: 1
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerr=
it-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvp=
n-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2026 14=
:02:37 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--bt6Kjg2MCFU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru has post=
ed comments on this change by Arne Schwabe=2E</p><p>Patch set 1:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #d4ffd4;">Code-Review +1</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Change looks good=2E The sa=
me r6-&gt;netbits with %d is also in the Solaris, OpenBSD, NetBSD, AIX and =
Haiku branches (add and delete)=2E Maybe fix those here too, or mention mac=
OS in the subject?</p><p class=3D"blocks" style=3D"white-space: pre-wrap; w=
ord-wrap: break-word;">Commit message: Signed-off-by is missing, &quot;unis=
gned&quot; -&gt; &quot;unsigned&quot;, &quot;instead %u&quot; -&gt; &quot;i=
nstead of %u&quot;=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">change 2472</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-=
Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I3d668=
246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div style=3D"display:none"> Ger=
rit-Change-Number: 2472 </div>
<div style=3D"display:none"> Gerrit-PatchSet=
: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt;arne=
-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Comment-Date: Wed, 23 Dec 2026 14:02:37 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--bt6Kjg2MCFU=--


--===============8290736273331387091==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8290736273331387091==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8290736273331387091==--

