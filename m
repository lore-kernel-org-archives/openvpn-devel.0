Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE58B606A321
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=iH3uYNxd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A6ShiWBd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LvRLi9dQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CdRGWDXz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/mRcLXrHFfzRcmAWiDH+8Fv+gpD5EC/N7JAPKeMcoZ4=; b=iH3uYNxdu9YaDRt7gINoX7rXCC
	HXShjhVF4aIDCnJLGN8TV1gHdIEleJUy6unZsIvyxW8nZUgk5ZQV6o1cYSu326F6xfAaVMHBlbPSK
	qr1a00Hs2v0+4PaknM883GcNf4fVNpKtr4KjKRMHe2um79W/h4hZZTe2Kf/Rp+onf9Zk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhSJo-000000000LU-2VTr;
	Sat, 26 Dec 2026 14:00:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhSJn-000000000LN-173Y
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZfA08tZIMmRwjDEmzocSurHaSlFbZ8ma7ULisnW2B6Q=; b=A6ShiWBdsqJZgJMfXCOwtZZe4a
 /0TF03jkBygPNuscuJFR0VCXKAbujkM2LPxDgKGCA3H9RJ1RaBJR03z/D7c0Na/6yx9ZEzLvHUi9H
 S9rwDetl+x7ZksQ0P38jPqhBePS177iQkQQ1TAkREC2XxdgDrWUBxG2ni326P1KrOc18=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZfA08tZIMmRwjDEmzocSurHaSlFbZ8ma7ULisnW2B6Q=; b=LvRLi9dQ2lAiBnDUrv1Yqj27UL
 ucK/3DHQL/5545UGKOVfDZzNFzKCFnueBGdK4mITH/Y47nRmu6w6S9hMWzTHENDyB6vHeMwofBPft
 b5SQosVh5aoXMAB7m3/fsZXAJo/hRl2Lzc4Ci/UcPl+3pdt0BHgTwzn3969dH+iUIHVA=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSJl-000000000PO-3DjV for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:00:19 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso31097795e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798293611; x=1798898411; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZfA08tZIMmRwjDEmzocSurHaSlFbZ8ma7ULisnW2B6Q=;
 b=CdRGWDXz6Hlwi/WXpiLiwejmYqPlUru9hsdZcefNCl3j2aDKhIPjJhuppAFZ71p88y
 ULRMgSpMVpQLw8H+GRk4sBld9s/79bw7g0eEZTQNBEALfIyOn/bSk1DrVecdMEmlX7Vb
 gol7jh5RD/2uFBKru3hh/DOYQoZzCTe8080BJGruLjIMJEWogqfcv/scWqox4tbpCReb
 AGrQm95Ra4YNAobTV8FCBvGBetb7qR6Tbvz/jfxqhsLKGhz3/MqDuHkKw+3cnHQrvuxR
 yp/0LBLpigM56T05TDo3SGKnFxtHa4MIT6Yo7faY9x5CGWG2jLtwz6yxvL5ijlj45hu+
 t//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798293611; x=1798898411;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZfA08tZIMmRwjDEmzocSurHaSlFbZ8ma7ULisnW2B6Q=;
 b=ePaPzMFDdF4hnvbp2RkTHp0PvUreLToZOpPfi9AfhBaRSWBHzfbXW5zlUhgNKQynZb
 sGO9mBMTl4MVOVfzi1fL09q1bBneXS9CmP2jgkj5GutV3zZqJEKzey9kFrwo8rFzeThf
 IJeasludNYffTx0Vcp0MLGwHkg/3z2xWe9CTYrE8c0UASnr1p5qYSwg/d5q9YdqkbNpF
 mFJ9beyEQ36bhtmC8VcWf2wiTJ5pgFEMkE4rXsY4XS/xNi86eNpQ7fOkxTVBgIkcr8Qd
 3HajyneXopxV+15xT/SZYxKz1DpNsO14Q6QU7Z8tPrbH7WltQ8Wy1QObq4ufmPuik2dC
 YZHg==
X-Forwarded-Encrypted: i=1;
 AL+hErE27PSEy86SNC/SjudZYt4WymJAdHZsjIbd73oL9TpF4Myc90vH8o8/rSfueEfqIHi3AP5niKKwMdt9MFNB@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE4finRGnoOQ8VLXsKvaWqGNiEkhChuqG/AhPZRzvPJ4TmIZm5U
 vuEtZDA6TgoliAZAwK766FPBrgBvRUcSKbWHBbhqzgFvhO6u8pHzj4GvI5IFEJIyrxwB/ftV6UK
 +dTt1vCXnuwms3rlC//yuCHLutHOpEtj3/x4FLPp93eH2/zO/5HHkyftu5AqtuPppe1W7dvUn36
 UlCFKXhw==
X-Gm-Gg: AZFdTZc2M4sT9YygBFmRw7ALoQaVKrkXg9feFPYmzy8oxnxPwNqCZVBLeSLzX5EXgnD
 2dOyAc/ijclNkg8kMaLhOXsKQ8YO4oFY8FXjhad/CB02vjkQjYXbV3Ielic2Dp3Sl++2ikOigoP
 YBPqhXnx7FJ1r1akMfD2kpb1HzIQYlrdc+Cqw7SaYBJ7WcGOQyoR6OWtDvBbBZF+m3j6s3ufKaD
 AhiuuY3tPAEZqWNM5ebRv6sv8d9OEVceq+fruzTXxQIeYY8z7v5p/o4R6PUZ5HHoCvG4rGAvO9i
 AwtOb2JIpBEs7aEUcyliXqzDFn0HBingWtGVOvaiZZpmEVnObm4On6aafTX/AGNj0NBcVQrZXuu
 GCNrNjdbP/wNfTqitEFy1UjsgbzpBKNotWINXkqhAnhTer1d3Vv5WQANQA9KLmq/u/A9LR8rq6o
 nI5LF/lHYf/OmouINbkKzbfSZCYzwxi1ETk2swbPWSlyTufbiFY/nTL6zJIExnULvqamQ+6o/sG
 drPQAurrWQk+5G7KvwTAd7RUYsfoKNsMgPxE0h5HdSlH5Bd1D9Bwuzg+hodnhOetYQRNTiSp+sF
 Jk7gK9dbSKpZtOBcW4RD9MFKzQBViLWMP4SkslfuiQXC1ebpFZvRpUbfgVcFe9EPnS3xijjC3Z0
 iBXAlKbUuo4XH8/4ZngEwoS85x0RUscurxPmtHHwP9OAT9ZpbrosbSdNPEDFe8cL9FwDabRb2KH
 42nDvYCKLlr5u+Vtv+1OowmzUuRI5TOQN9zQmlhw==
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id
 5b1f17b1804b1-4bdcf8e3456mr240515315e9.26.1798293610879; 
 Sat, 26 Dec 2026 06:00:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm304085595e9.0.2026.12.26.06.00.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:00:10 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:00:10 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2d514f3078278eb224e3ba7cef1889ddc5b837ab
X-Gerrit-Change-Number: 2485
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2485?usp=email>
X-Gerrit-Commit: 87e75ee870c2d5d07138ce5d1f20c90bb4e9ca0b
In-Reply-To: <gerrit.1798288090000.I2d514f3078278eb224e3ba7cef1889ddc5b837ab@gerrit.openvpn.net>
References: <gerrit.1798288090000.I2d514f3078278eb224e3ba7cef1889ddc5b837ab@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MDkwMDAwLkkyZDUxNGYzMDc4Mjc4ZWIyMjRlM2JhN2NlZjE4ODlkZGM1YjgzN2FiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e1cdc2a68e7dbf27a28b62e9918deecb96ed169f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhSJl-000000000PO-3DjV
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_util: do not
 accept an empty string as integer
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6266116021007200080=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6266116021007200080==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NQyyXGwd2P8="; charset=UTF-8

--NQyyXGwd2P8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Camilo Andr=C3=A9s Mendoza Pava has abandoned this change=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail )

Change subject: options_=
util: do not accept an empty string as integer
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

Thanks for the review=2E Tha=
t is a fair point: the change makes the parsing stricter, but it does not f=
ix a problem that anybody has, and a config that works today could stop wor=
king=2E It is abandoned, together with the other changes of this topic that=
 build on it (2486 to 2492 and 2494)=2E

Only 2493 has a case that crashes:=
 a very large number in "remote SKIP n" on the management interface overflo=
ws the index into the connection list=2E That one will come back as a small=
 change on master, with the existing helpers and a single line about Claude=
=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: abandon
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I2d514f3078278e=
b224e3ba7cef1889ddc5b837ab
Gerrit-Change-Number: 2485
Gerrit-PatchSet: 1
Ge=
rrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2E=
com>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Revi=
ewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>

--NQyyXGwd2P8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Camilo Andr=C3=A9=
s Mendoza Pava <strong>abandoned</strong> this change=2E</p><p><a href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail">View Change</a>=
</p><div style=3D"white-space:pre-wrap">Abandoned

Thanks for the review=2E=
 That is a fair point: the change makes the parsing stricter, but it does n=
ot fix a problem that anybody has, and a config that works today could stop=
 working=2E It is abandoned, together with the other changes of this topic =
that build on it (2486 to 2492 and 2494)=2E

Only 2493 has a case that cras=
hes: a very large number in &quot;remote SKIP n&quot; on the management int=
erface overflows the index into the connection list=2E That one will come b=
ack as a small change on master, with the existing helpers and a single lin=
e about Claude=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2485?usp=3Demail">change 2485</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2485?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: abandon </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I2d514f3078278eb224e3ba7cef=
1889ddc5b837ab </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
85 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilo=
mendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;open=
vpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--NQyyXGwd2P8=--


--===============6266116021007200080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6266116021007200080==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6266116021007200080==--

