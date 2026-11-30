Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777AF606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HBSfkAW3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iLqBvGfc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=csC3FLA3;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dI952NrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fq/5n1/JAg0Pa8Qx2qabcwYB20IgrALeTw/PFKVWPS4=; b=HBSfkAW3C6U5zwnjwZ/kaNABXF
	Nt7Qv7U069YUHRI++XfTrUm3+0zKyOs4N/a5hV+z0rp0DIuOaUSV2YSWklNAtSBioG8jJi31HvoPd
	bJTOqBZanfIylqaSpUPzXQaKaOqgycVg7Tg8fQkpsy7zmMZsVT/u28oaxbKIrAjaco1I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY6IN-000000004qR-0U34;
	Mon, 30 Nov 2026 18:40:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY6IL-000000004qK-39pb
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:40:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cFW7HcWKy0ueCxik2tmotMNBZlhugDE+mGHhVbjjwLI=; b=iLqBvGfcM+ZdsBknQL+Cu9yLKE
 e1HN3NhOB9JE4MJsDwQAA4vNmyuP+96Z9ygZuhzm4hDdHV4GfDWFyo34vkux1cCR54E5hNW87Zh0D
 Zq3KWiPMwp9ZxjDpSxUAR1MM43iUjsc271otBLduQDuuTcT47zQwQMK0qTxBZtHdbRnc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cFW7HcWKy0ueCxik2tmotMNBZlhugDE+mGHhVbjjwLI=; b=csC3FLA3Oxddfn8u46ku7tUD4J
 vovLJx/Z62t1LdGZ7+korxsLHJHw59sx7yLUwobTHZueA3a8WQea3DOiV/ecZOncaK1MRMAdX/1Jn
 pcyd8GMA/57zjMY55wdHxFeeZMmiql4sw7JtHG6FYGdAWr45GSDJfclGJlaJzQ98Drd4=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY6IJ-000000007c9-3BEz for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:40:09 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so94023615e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796064001; x=1796668801; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cFW7HcWKy0ueCxik2tmotMNBZlhugDE+mGHhVbjjwLI=;
 b=dI952NrOlNdAV/sTXxG4IF2V85DI24QO9kyzbFEmv9pzIlE4pbsqiUaCM/h0Gi/GHA
 zjQjx7sPsw6THis+gEM8NASWf8NvzqnIKJ09qc1jsx96U8SxGClVnn7EifAeZvN+WdHT
 hPSuxD2ql8dzQBDEz4rCzqkxWmxrQp6CrWEDI8JIyKpkvWPBAjjx+z3BC2gV+MPhrPp5
 ys3B0qA56qoIjMeAnCmuQilWz53rwSLJVfr8Rv0M8Krnif0VsGSumNp5V6H4u5m69M1h
 y0PnpO/zbhGMnzZQ/M6pgYwxQZFGxFoSR+edrcHejA1PvkuCXO4o0LwtacTNE0eUSevI
 sSOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796064001; x=1796668801;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=cFW7HcWKy0ueCxik2tmotMNBZlhugDE+mGHhVbjjwLI=;
 b=f0az0cKVxOl2fWlkEvxY8vwvss8UbXiRM0uBtn4TvwE515d+PQHcGjT+S9W0LVrM/K
 FSS1i+sR2TrBFToVk+J6bK30kC6//jAjmoWvcel+gr+8P0fTsDAEg7uNj40N1c59NXZs
 OPtXIYJ46beEbJ+25V+V5REeKIy54CyMZoNCYJX/j6iYLVwBD2RJGTVnzM6Wn3Bb0Lk2
 bwMlr5gi7bYt7XekbvrrSteBw/K1+InrBG84A4wPpye8kk4JHIAVkxlDL/tXS9Dg0kFi
 sbGxQ75VZaIknRhPaYRicOSTTUVvr6d0llP7W8hEQt3tPkILqWWbzdW/QHLw3rtglnlg
 kiAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFV6WoVAA/ZQEZ+DbLQj3j4TftaWbdHKBOIEjlzhS9RzEwOGWpHWfU6EYBkFSje3HVI4kZIrXOEk1RXfjWJ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+cXgXZRgbA9ZDvyBnURseHYkIMkM8cs9n3VdjT82fT7+xsXn4o
 Q7+QqZM+CKZI4Rg3ygskPsMiGYBvCOLZBQrdncyrBc/WmATEbndAi2/dV3cDBiNn9BIAPT+nGsQ
 49nbgmKc04XuDN6hp/RTRgKeaHT9nSqZEB7Q8dbtYr42acF9n3+4DP6rIJqR8V6Wn3KJYqL/qSG
 63v16eLg==
X-Gm-Gg: AZFdTZciPqX0xM7sFFdn0PyIKWfZLc2RZGixSptS9GeDB/lRRPx+h3KN8dNM517DLCX
 fMOLK+GlG7JUL6R8mwTbCKX49gM79lKUcHz54Php4H0rWBvEHDlJDZQ3NIyVY3Cp6fWRr+D4glZ
 d8B/x5RUB/+yxWPz1348uEn2b26jUYaUe9EGnzHSrIdWvK3y/b6zW8jTqa50HGeBjiZSudvbTeS
 dnAFlBt/j5bLB4kE6OtXolOoyZp5BUcRkO3PeoFFdslKpW7CbmhUVvPOyIpVg1qsaETPIG9Ep01
 RfNO6VKlL+o6KiLwSJNsrtwglnT+b03tTaIst2YgONaEqjbfyYncvTsnDmZsjIYPc4Hd1303b+H
 eenZPlQ5wdgBd/xp6MdH7WcyzOLLiGBHL3PIMvutuRJiD4kAnhCNDTSUarq8rzS+zIEHuEqBg93
 crGjv10rOon6954ZcAD3Krobq6WY9JYLnZTWPGistpZ776hCuf8Lw9P69zZNCLxEFiiKQEdSN/8
 LnYD1P4BiUGfEXxc1yN0VHdUfS3RX1RRP1s8do8MnzSyEsiQ33pci2eoHIS5gnVISP9DNov80tK
 LzGG5oiVXZjqKDxP9wCE5YTLEHqRoQrWLsL0fxdI0Xdv7nwM/Rj27nVjzEiKhkUCvUysKEp0zxW
 L+H2AXYp4O96qd+PmbBM7JPTKXBoEK0q3rIdrw0w5GE5MujMFGROG45gAz/wkGAcSZ/eEHA8QiV
 wVCSFkb8UgM4hHZe8=
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bb88817eb2mr712426685e9.19.1796064000948; 
 Mon, 30 Nov 2026 10:40:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1170562365e9.6.2026.11.30.10.40.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:40:00 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:39:59 +0000
To: Marco Baffo <marco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408
X-Gerrit-Change-Number: 2360
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2360?usp=email>
X-Gerrit-Commit: d126bf6523147d534a5f6f4c31ff989476cd733b
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 18:39:59 +0000
In-Reply-To: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
References: <gerrit.1795779011000.Ib20f4965f25472f47b98981d54eaf4e2269d7408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Nzc5MDExMDAwLkliMjBmNDk2NWYyNTQ3MmY0N2I5ODk4MWQ1NGVhZjRlMjI2OWQ3NDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <afdfc9f709f34e3def14407b98a8a359e7d3721d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY6IJ-000000007c9-3BEz
Subject: [Openvpn-devel] [M] Change in openvpn[master]: options: preserve
 local DNS across PUSH_UPDATE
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
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org, marco@mandelbit.com,
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2078017050454200850=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2078017050454200850==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IrQU6wE7Riw="; charset=UTF-8

--IrQU6wE7Riw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marco Baffo=2E

R=C4=83=
zvan Cojocaru has posted comments on this change by Marco Baffo=2E ( https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail )

Change subject: op=
tions: preserve local DNS across PUSH_UPDATE
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review+1


-- 
To view, =
visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail
To unsubs=
cribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2En=
et/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: Ib20f4965f25472f47b98981d54eaf4e2=
269d7408
Gerrit-Change-Number: 2360
Gerrit-PatchSet: 3
Gerrit-Owner: Marco =
Baffo <marco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>=

Gerrit-CC: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Marco Baffo=
 <marco@mandelbit=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Comment-Date: Mon, 30 Nov 2026 18:39:59 +0000
Gerrit-HasCo=
mments: No
Gerrit-Has-Labels: Yes

--IrQU6wE7Riw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marco Baffo=2E </p>
<p>R=C4=83zvan Cojo=
caru has posted comments on this change by Marco Baffo=2E</p><p>Patch set 3=
:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; p=
adding: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360?usp=3Demail">ch=
ange 2360</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2360=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ib20f4965f25472f47b98981d54eaf4e2269d7408 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2360 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Marco Ba=
ffo &lt;marco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Heiko Hund &lt=
;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Marco Baffo &lt;marco@mandel=
bit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Comment-Date: Mon, 30 Nov 2026 18:39:59 +0000 </div>
<div style=3D=
"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> =
Gerrit-Has-Labels: Yes </div>

</body></html>
--IrQU6wE7Riw=--


--===============2078017050454200850==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2078017050454200850==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2078017050454200850==--

