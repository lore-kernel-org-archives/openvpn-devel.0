Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F76606A683
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=T68miZeW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XHcqHM8E;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RoidqSs/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EVq5LQmt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QD0iIcQ7eCrkbJEIMpJWln9JQO2tF3XLPiCP9MXktEQ=; b=T68miZeWHhlTSBl3B/JkBWqLlo
	UXP/99UVMskSAMn/5Hr6l1ePZGuodSJpNDpFtrFMF5ZjSFoCa6eBRGBhrD2nlZHIwwuNQEK7NSgZT
	D30Ck8F93ze7y3xLwMWmDBCM2NGdIW3OdMFsdEeJkBnXdUYFdjx2QZse8cHEsZbvjMvc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZrO-0000000058A-2nR4;
	Fri, 18 Dec 2026 15:27:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZrN-00000000583-3kZV
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:27:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OwSUPttmbqD7dhujNIWMmI6IgLejzfmvrXs2713M3AA=; b=XHcqHM8EAnnhUnMMgLQVft07Iz
 bMBIfFpL0qLBRnNz6/0BnSK3qZXJ5zJ80d0q9S7rQRBIQq8KP0wWy+cagi0B0pe45vsj2RZOkdirb
 tvW8EtV42PI4CSDG9PRvTwrIKdJNSXs/AAYOvI8uMGzPQHxqkw/jYVK+pZyH6AgRn3FA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OwSUPttmbqD7dhujNIWMmI6IgLejzfmvrXs2713M3AA=; b=RoidqSs/lKQnBnsBZtIz0OwBbs
 7xpKsOw2h9cUPW0yS8HedMowEGw81pKR2g0HdcWtEqZlzOcS8yFg4fRmA+B67MRmN/qYhoACnhvkw
 Meyw2EzLv9eMbk6Rg5jusCF3BT2s55VqcxRuipF5m0a6ndtEOjEmEDOWVgqyV91UhEgI=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZrM-000000007jp-22sY for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:27:05 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so18268235e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:27:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797607618; x=1798212418; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OwSUPttmbqD7dhujNIWMmI6IgLejzfmvrXs2713M3AA=;
 b=EVq5LQmtxZfFxh304qEY4U4IOU0VNXZdjG4z/MChormUY1ip9wLRY9P+QnfX6VMwGq
 y0PmD7S8z/YpZ5IR1f1F0p4ORk3qeOXQly2oqat64whuzNhhAbhVRIlcppX5xbBOjSR8
 zMTaEwX6aeuN2vBVuzA80WUvkWsioDIAL5AhB1hqXPcMikplWkygvqIZPUAPjpWOPhs2
 QsELVG2UPk4BqkfBMLH1J0Qg5W+TYu5Cj4ljiIBeXw7D8NkZEwA/5/MXPdUb2IF0yNqi
 ig2eGA6IWE/isHlsrKXmjAQMqPj694Nrpq+H3+A2qeA5gojeSXZW0GgKLpa4nGwtpyWz
 p3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607618; x=1798212418;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OwSUPttmbqD7dhujNIWMmI6IgLejzfmvrXs2713M3AA=;
 b=M5m8iCJnXRq3xJOIU1+j8cvJad5cOV45b84Y/HSUmYieFYv8G+Z6iNoy3WWKP3y6+t
 vGPDaVPlAJTy7byJ6LQu6udXlf/A5hcj4FSJLzWIgrS0iyMNEJ7UiJZG0UdMFWQaVHue
 fxc8QonNJ4LVN3FXk2gJss7uWg4Im5wRZZLybzIwOI7fy56DaDWcJxjrjrBMDp18fDga
 sGuW6dvsst8T7P7kAae0IflaXaL1eVRZNBUqc4kXMFejxncRyS8ifb9gcqB9vZtqE1n3
 Xr2PWYv5jJfcCxyqtikMinqTyoFHdGyIqc2Nt8Jyem6gvwbB7s8l41KUgNqpGgWq+ISR
 /4Qg==
X-Gm-Message-State: AB4q+uGLR04lmmNi8XGleAHQMOKh6UhNCwqMa3woAg05d2doF6TB86zn
 as/BR/1biqgfom+gObI6ES17EPYQL5MVrhchyYGf4XfmUp25SYny0M8lQCGn4x6HJEYkbu45p3Z
 Xc6uvXqLrD99xevmhMZvkEe8Z4eiyTakW3DeUPE+nVEPlBTU0HKhj3ujpNIbBtQKdmvve
X-Gm-Gg: AZFdTZcE8MtfPlJgIqDFj9EEPeQlbGcMwAY0hN7xkKnfDVZx3o4sFSdbaVX3WBurgFO
 lRQDhPdBEmMlySrW2mBpBN9ggSD5NatpFACAtx2iD8MAhDbwVHZowU9X5MzDA1lct4VY0WSZdGH
 Ix98DcRkunXaXd/9hmNDCnrGiKe1FZpBjoCZeXnG+VW8OHZ6V+xtoGcZlGZz+7Tv9fXfVJlPYXW
 EwXBinXooOy/Xom9L5rp3jQp07HyVu4H+SSQcZneg8pS0gZNEyHV/HmEqYG9Y4ltBbWL/zDjDFD
 leBuhdu7Jz6zLEpyXcolOfBPyZQ9VWb9RuRzj7g/7vWAk7UVAM7sJGP7y2dJUBDpO6IagB1c1AG
 6AqsRjuLkCvOIXDQuPxG3iGx5Q6hj44vT9ZjWjbxzgue0jlhxOB1sOAFD4jwFCm2p8qZ6J7iRvU
 U5ndib7rwqpFNfAWqpf08QMTpybFb911dzifxXmBQ0hgf+gfdisV+dwvHJvWXsB1M4YL4TdmsDJ
 sJ7qxT4ZtQjvyUAz6WUGjqDkZBcly/jOOOfKx49TvkK7R9HFdRePo1OXXMA5SG3hWNPw1Qn7N/j
 BW4+GbyMiCuTJFom85VqCFk2yBQ8rn6MdUCEax+CxWYgUsPmjm7DFfhkMCv0nMSvLcocUSZhGFB
 sbuyC5OFEda3ryxmphV8zZAkj9N3zTjz8bFDH2lVj27jw7R41lKb58kBfp/GanigXBwIyf1jT2o
 jINZzcKV+qo2TY04Jorw+kajSRxuOUPr0ms3vBLAQ=
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id
 5b1f17b1804b1-4bd9e0c02f9mr109096525e9.24.1797607617737; 
 Fri, 18 Dec 2026 07:26:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ae2b32sm53418505e9.4.2026.12.18.07.26.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:26:57 -0800 (PST)
X-Google-Original-From: "buildbot (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:26:57 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: combinedCheckStateUpdate
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1
X-Gerrit-Change-Number: 2446
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2446?usp=email>
X-Gerrit-Commit: c7eb17e92f1d05311edab1c4ffc68f1f22ec82ba
In-Reply-To: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
References: <gerrit.1797606712000.If1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjA2NzEyMDAwLklmMWI2ZTI5MGFhMDU4YmE3ZmMzZWZiNWI5NGFlNDBmNGUyZmNhNWQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2f04bc3e57eb6aa03203d674175d2b1f2b4d9aba-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZrM-000000007jp-22sY
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: Add special
 AUTH_FAILED message to indicate missing ACC support
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "buildbot \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: yura.darnobyt@openvpn.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "buildbot \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3727655418836734608=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3727655418836734608==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="55pt2kZphLY="; charset=UTF-8

--55pt2kZphLY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The combined check state has been updated to SUCCESSFUL for patch set 2 of =
this change ( https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Dema=
il )=2E

All checks:
Successful: ubuntu-2604-openvpn-rfc

Change subject: A=
dd special AUTH_FAILED message to indicate missing ACC support
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E
-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: combinedCheckStateUpdate
Gerrit-Project=
: openvpn-rfc
Gerrit-Branch: master
Gerrit-Change-Id: If1b6e290aa058ba7fc3e=
fb5b94ae40f4e2fca5d1
Gerrit-Change-Number: 2446
Gerrit-PatchSet: 2
Gerrit-O=
wner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>

--55pt2kZphLY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>The combined chec=
k state has been updated to <strong>SUCCESSFUL</strong> for patch set 2 of =
this <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3De=
mail">change</a>=2E</p><p><u><strong>All checks:</strong></u><br><strong>Su=
ccessful:</strong> <a href=3D"http://buildbot=2Ecommunity=2Eaws=2Eopenvpn=
=2Ein:8010/#/builders/684/builds/3">ubuntu-2604-openvpn-rfc</a><br></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail">=
View Change</a></p><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn-rfc/+/2446?usp=3Demail">change 2446</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2446?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: combinedCheckStateUpdate </div>
<div style=3D"displa=
y:none"> Gerrit-Project: openvpn-rfc </div>
<div style=3D"display:none"> Ge=
rrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I=
f1b6e290aa058ba7fc3efb5b94ae40f4e2fca5d1 </div>
<div style=3D"display:none"=
> Gerrit-Change-Number: 2446 </div>
<div style=3D"display:none"> Gerrit-Pat=
chSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

<=
/body></html>
--55pt2kZphLY=--


--===============3727655418836734608==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3727655418836734608==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3727655418836734608==--

