Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B7B606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q1kMaxx/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TV562vPp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hcmyCHkz;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Z9M2gkNt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EcFpmhJ9jUBO+t68dltUX4rZGBdMkXGNz61mp78mho4=; b=Q1kMaxx/ntylEghsJM6aOZzQl/
	weL8fovJRdryln2l6Kjh94+pVl/app7PzGWOhi+8uKNLGnl/bLUpRulwdIFFx4kG7hU031dbTkrna
	YHW9WOMNiTly0vJIBexb2Vx/LUYcPjeCtPyznU0juVBkQrhjDiyI96qsQXlFelH+k1Gc=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8oX-000000008FO-48eL;
	Mon, 30 Nov 2026 21:21:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8oW-000000008FH-09lG
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:21:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LOtqX0tBC93JU6RbjpwmyqH4Jn8KrbawYRLsE3+IT1c=; b=TV562vPpGbhzBPu8NR+lwGaxfB
 hFKN4PqYP9eLACUeDfd/5zP7cOrWRL3M/GOJxhhEtihkncbEnAh0EWYEZb1jHWIxrBhw3XEn4et1U
 7nPqVaSemjYpD0O/GNop9CFgk6vYxijxPdlzUjMzVR3DG+8XKNUEf7DgW+kCOn+C9BvA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LOtqX0tBC93JU6RbjpwmyqH4Jn8KrbawYRLsE3+IT1c=; b=hcmyCHkzuHQt5SFZ5lIFqNd8bB
 dQ9DDuLWYJ4eGaffxR/hbZdtsEgpAPrXjELUvwhsegxjjIDcTYVUUtF6ZTQ0Ad7F9rLSWVhDiX5An
 gLNeK+3EggGakA1MKHNFheklolX0Fwib3GFglnzylai/o2d5Jcy+b5aHZfVE6Z1Uda+4=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8oU-0000000008y-2NYk for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:21:31 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso98959245e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 13:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796073684; x=1796678484; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LOtqX0tBC93JU6RbjpwmyqH4Jn8KrbawYRLsE3+IT1c=;
 b=Z9M2gkNtZtRr2JyvOHhgMjDrqfHANaA5xmQjFG6xhjOu7miYejND00XgJaj1TCm5pM
 LkklZDC3V41Yvkis3SVYU/+3wkXRADHxyLG1O1zp6hZHzWWJpizWOr6gENSasQoG1Wf+
 aIhrhP6x5Sj0XbGj8+zjia1cu0bMhWsVh7Bn/cPBE68KDxCuALGiQ9CBUqxKCGsxEnYz
 eyFGfpaPVCZIAh2qolrRRg+nSq96iCQr15euobUy+f6JI7FXFMFL3dB05FsO4mhYEdkA
 miyg3sep5F1UwkdfPDi/ObbSM3cy5KWhr/6t6tU+Vw7c8Fe5cbnQnDAj22gmK5JIPAav
 ObHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796073684; x=1796678484;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LOtqX0tBC93JU6RbjpwmyqH4Jn8KrbawYRLsE3+IT1c=;
 b=zkGW0sqJyBiIsxa1XzeJdFQsK3KgNG39CAUezwDfTr8Mb2cYLhprKLmq7NASWrtQ3B
 FgvDzVwngNq1x2/ndVvNgCV3Qpy4fmS7Dn8HcSKkiijkhDU8onLfAwYh+ih5ozFCgZJ2
 La0BV60u2HSplbgdoIebyhfpIm6niJkYckJ8+aMX+bFt11VwMhLV11W/YSgPtzj+z7iI
 KlaH+yhENnpWKrcIns4PHCKsxQMv2VNiY0qTATjAPv4uVR2NFbrmV6wXHb8eEzk555tp
 Ob+7kfDUsuiR0tY6NxNtlawNqGkPnSQCHjms89+fQcVIWEm9ITVvzqmXXxQmO/SmGLgG
 HJlA==
X-Forwarded-Encrypted: i=1;
 AL+hErGrdh/diWm39I8Z/YaHBqKuSp5fJkDSQZCOf+yvSNf+Dg87UOVoqfm5RHlyZ+rfRzHG64HYiBBURed0Lp1b@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8x83qSBfsLK+ntftSPW7a3ltbx3gYc0aqR2M43xKnlNZTe32tl
 G5/AcqhcJTeD5pgLoA2FS0r3LwNIaymER7D2JiYbqOCS/7HHUkwvsflEVfWGT5E50WB1TKgFSs2
 sXGY1cxGP7Jk9/P20Vvng/K4w/Q8U8ZTKFgel7qYayh+ykBf3WnwPXXXhjpAT4JAd2TEu
X-Gm-Gg: AZFdTZddThloLs5tY7dqtGepuHROo+Akeek/joVXb7S2qXUHzymfutLqiIUuBdVj6Al
 aafDpARL465r0+mi7Sje5bhTuWXszPRmg/PPXIs4N90fXuVIQCSrFTmxbta8Y5g8yNCNCNR4OMO
 NiCX9BL/4ogK53vjefgFrIg6fI8a++THbJ0YGS59rbfp0HbCzIpUMmF5gixqEhZIF7vRYFpVpsI
 3okh6tJiVKCeLlb6vzaCiUO7qg750zkAQPODR1YWLOm4Se5vXYLeadF1dyNrTfoG+fwd6H7qJk4
 5XZHins8/urkd8ftO3Hrwt468nANhtZHTFV3N/a6eSVVM6cz0pD3x+jY25u36VilY6PTf9uS6NT
 ngu+t4dpXz+MyU2tCMDi4Txl2vPZxBWvQMqkIb/LcsgHAxWdKV6xGTukAqfbRHYghYHi2ML+iHW
 PT3n0dMWgXEpl4CW5VMCRjN9FEn9sVVlPMPfB/TdoVm35P3BQ/Rb9Yefg9/ESz6+7C+/ZwJCZYE
 8s9oghCxtS51Gzy5iSk5YvBtvJ6BR2mbqCVs+V5y7XgDihJTfvt6duOHWZw6hvuRHM19xiVAW/G
 0y43zKeNhnUyaJRMuJVJld451E2Flt+9O/Szh6MypGa0T0pH5HOdO0VErSDYSjFlozOJfaAi4GU
 MyqsW+WLuAkT08NTWSlaMAZkNHQI1M0Qsbt6VgDqVcGnmIY6zHGB9DRowtZFG9oIjKxGgNCdf5m
 zuC8Vc7bTFyMTC+W6LMqGe7Ps7tCyCOQnvcIqq
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id
 5b1f17b1804b1-4bbc9f80be9mr43861565e9.1.1796073683824; 
 Mon, 30 Nov 2026 13:21:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad644140b5sm63609457f8f.17.2026.11.30.13.21.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:21:23 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 21:21:23 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
X-Gerrit-Change-Number: 2382
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2382?usp=email>
X-Gerrit-Commit: e530205086e4926692463998f9cc2bdfc475048c
In-Reply-To: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
References: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDcxODc3MDAwLklkNDRhYzU4ODFmNTcwODhhZTc1YWE0MGRjZmM3MmFiYTBkYzk0ZjRlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bb0ee73c34cc65ec0e1596db04f968236cd1fd0d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xY8oU-0000000008y-2NYk
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: split
 out the letter and digit check
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5152575591140319925=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5152575591140319925==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="27mUW383/5I="; charset=UTF-8

--27mUW383/5I=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Heiko Hund has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2382?usp=3Demail )

Change subject: domain_helper: split out the =
letter and digit check
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Abandoned

not needed anymore
-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: abandon
Gerrit-Project: openvpn
Gerrit-Branch: mas=
ter
Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
Gerrit-Chan=
ge-Number: 2382
Gerrit-PatchSet: 1
Gerrit-Owner: Heiko Hund <heiko@ist=2Eei=
gentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: op=
envpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--27mUW383/5I=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Heiko Hund <stron=
g>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2382?usp=3Demail">View Change</a></p><div style=3D"whi=
te-space:pre-wrap">Abandoned

not needed anymore</div><p>To view, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail">change=
 2382</a>=2E To unsubscribe, or for help writing mail filters, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</=
p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsco=
pe itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link it=
emprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: abandon </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2382 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund=
 &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--27mUW383/5I=--


--===============5152575591140319925==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5152575591140319925==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5152575591140319925==--

