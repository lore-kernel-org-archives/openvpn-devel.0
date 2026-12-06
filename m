Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069C0606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NORKZkAq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YXIQ7gby;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Idhq8Vw/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gl/x3LPY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vmjc0QsJMc4DFKnRih0Gcb2QmhuSNF9G95IjLDNsExc=; b=NORKZkAqZcaVOVxeUAhVztFDfz
	kg8eIcL/P0f9gCTJk3mePE6Zb+8SftQpYM4KDJhu/N1KZiQJiYz9LcPCm8qIxrJnHmOG1Ysw0QCGJ
	aV98yXXBOG66C6WWt+b3WXtGaBq+ejUESZO/Ay21XqM/96l+OC1h/0g7g8FYUDwVjB0c=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaGjL-0000000026i-3w2F;
	Sun, 06 Dec 2026 18:12:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaGjL-0000000026c-0iyS
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:12:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v/vhVaRTb4GC0T0itcCo/azJMABuDU6nAXLm3M42HPw=; b=YXIQ7gbyxedzmJu5r2XoiKZ3WS
 SjeE5nzT1VjLmg4WLEblg7VrA4PxU/nc0Umily8mOhc9SaDQJgnHqtI/VkYlHRiY5QkUSa+08T1mL
 px7aSB4UlbLysFQjNj3Sm/IFC00FBnywMnfj4pPggdvef+DuruM1PVhCsRTzUa4MMt3E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=v/vhVaRTb4GC0T0itcCo/azJMABuDU6nAXLm3M42HPw=; b=Idhq8Vw/M4VwhIJHLYurd5qwcH
 +Hdyvo5PQhGApUABpgPwBz6N2TurqemsL2IuugoZ8s6e813X4slb13C0qDaa3zF7zTTUZ3za/FUMP
 EqNNuoe8bvzuXLBV3/JR23Zxtc3ALY01WVJQCZ5hcqUttFZAP2mAmNtpYn+f6iHiNRUQ=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaGjJ-000000001Jt-3j7R for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:12:59 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so22863055e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796580771; x=1797185571; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=v/vhVaRTb4GC0T0itcCo/azJMABuDU6nAXLm3M42HPw=;
 b=gl/x3LPY7fqYlXCmr1ph9eHY0F5U5mAnflv3nmWKjERGSGXhS8bTz1I9auDiYWHku2
 0Z0q8qzpw3IUkOj1IecQAdngIM2oJj4rGEOXZ1bnzKu3aj5odNkIkRZjgspmgWlflHDt
 bGbG8QNFNlvXI+SiPz5Whk9dD0+/dmrc+JNdmDD5cfWcMWJ6l3tRzk0PdIjSqo6ijTqc
 Cq/Zujzf6dIxlCqo6fDRUEFrHevbgPoREzPulhDbDr+BDm+cIFykpNsC68G7yGINQc41
 Y4KKdGRSLAj1NNRqy0/Ka6Iexj8eZQKpoFAQvyPUyoXYRz6VsMaDy08XuuJUE7oxfgw2
 IGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796580771; x=1797185571;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=v/vhVaRTb4GC0T0itcCo/azJMABuDU6nAXLm3M42HPw=;
 b=HzXF7D4O2nTmmrC7FpK3uBFW/cHww6AQZVO9p9ImuaK2j2jAAd0m8C5nCNAIhlXdRS
 nu8THXs4cMtpvq/Kz9PwPAtOiku51ZGMIxlIkdN/oV4q8rOLt8uDN3+AKfm0KikDoNfq
 Rn89BD5upfTVI1Z/UcAYL8C2bi7Qim1S/hhZJXjMqi8+wnodTx0befsT1eOgKKPtAQBv
 QYeNSZpksygbPlQ/26CLIAU0VSWwuYhIENplptDavS8yKtZh+Un7aTzxezSjWFNs2Oyi
 3AGPbNYHIfmJTaPHQviWE/1/OpKYKy5sRgPIyV/G4R2gvl9HRHt5u8UtQkgsKJChkwsD
 TfDw==
X-Forwarded-Encrypted: i=1;
 AL+hErHIc5NfSNMPp3zaJpb1OkDJjPtX8qcUu/94ImlYdNDMRzZmVg2byYW/+YrK7MqTqU4v/4ROgEEoOkJHs1xR@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8GYNFgF0xrw/NayNH1UZXOuQ1HnBXAuuZCw23TN5CqZh9F+hMA
 02VyKhni5b9hHq3qf0a+uCQ8S4aYGURbrYimK2GNc9556AQd+8F3uy1TxLX8pbQf6YBNpB+3/Nq
 gU6V41x6uGi09Tea268LOdgRc3I8N8EWKLuEv5Wr1JB2sjqIWxNOdvua4b1UvUQYYkF0/
X-Gm-Gg: AZFdTZcWrWKBTBlbfoNkkdtZZiOKhmHaQSruwoI7VgpYDCGHiRXb5z9MQc2Ejy5Udof
 fcFeejxkPrRqthpJIoG3g/Ym8VuzGPgXmCWT5b/MoII0T/Bc1oxNvDf0zdZxalvj5WXGR3ouzHt
 eDv9Y4FdYaaPD41js81o69Z4RWHVDNEKaFPOmNbcOxoMZe8gT2YtpfMLRGRRoe5O82pLx9qmyo5
 RoWGOdxYDD56+7VCEiOrOuW5kib4qZS/oZJ+rOpbxbyxmZILmxShEbiQhyaZu4uCC1ggCRovxZT
 /4MfujK0557wlcDTaBakRcByXjwYSebyTIdOXaiQxDr+K9IEY82AczFhQw7XsPWqokya3y4MopS
 L01JvgQHCDqEk7L5cS+FsIV/ovQJjMFQr96PbOy95c9b27M/pIbMMomUAwYCBWOoTd5f0Bq0lzq
 UFDPrOf5opAKZ/vzW4ohqE5qdIb6oC185fWh+IIBISRjAD4bS7haYSLopwAuQbTSmzbKMlGNPPb
 NxzTQVKnLRi6ao3GUhnJezQ3GDDWNFKJpRBOp3tt7Xv66oLTS3MnUfbdlcpzczQjH6tuyJ+URLW
 Z/4M6fxGjtG3/FglN+vGsW1AV9Nd5TEP2SA9MSmOcv1ynktCB1E1IIRw9JQseUBnzU/yf3S6cuo
 XAo5AxPjNeQVo8XvTEKUFNoP1XJx6rc9sUTP2cORrgc9DnfKERB+JL5QoGkElqlD3z9BH07insb
 yOUmS40khpr8ZZaA==
X-Received: by 2002:a05:600c:46d1:b0:4bb:e402:33bf with SMTP id
 5b1f17b1804b1-4bbeb89b87bmr176533785e9.13.1796580771128; 
 Sun, 06 Dec 2026 10:12:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm17525524f8f.16.2026.12.06.10.12.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:12:50 -0800 (PST)
X-Google-Original-From: "Pouria Mousavizadeh Tehrani (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:12:49 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885
X-Gerrit-Change-Number: 2154
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2154?usp=email>
X-Gerrit-Commit: b0a0b59073c0c2283cb13c422e1603f9602a2341
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 18:12:49 +0000
In-Reply-To: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
References: <gerrit.1794074511000.I601454a511c9aac4f37d8629b1692266cdbd6885@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDc0NTExMDAwLkk2MDE0NTRhNTExYzlhYWM0ZjM3ZDg2MjliMTY5MjI2NmNkYmQ2ODg1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1bfd87e7e8c8cbd1ac0a324c5bab79d5fd55230e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaGjJ-000000001Jt-3j7R
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: use the net_
 API for routes on FreeBSD and DragonFly
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Pouria Mousavizadeh Tehrani \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: pouria@freebsd.org, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com,
 gert@greenie.muc.de
Cc: "Pouria Mousavizadeh Tehrani \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8487324500071904722=="
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,PDS_BAD_THREAD_QP_64,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8487324500071904722==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="smZdjsCntVA="; charset=UTF-8

--smZdjsCntVA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: R=C4=83zvan Cojocaru=2E

Pouria Mousa=
vizadeh Tehrani has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail )

Change=
 subject: route: use the net_ API for routes on FreeBSD and DragonFly
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 9:

(=
1 comment)

File src/openvpn/networking_freebsd=2Ec:

https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2154/comment/76f19c43_122aef5f?usp=3Demail :
PS4, Lin=
e 29:     /* FIXME -- add on-link support: iface is ignored when gw is set =
*/
> Done
This should fix it=2E
https://github=2Ecom/freebsd/freebsd-src/pu=
ll/2516



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/21=
54?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I601454a5=
11c9aac4f37d8629b1692266cdbd6885
Gerrit-Change-Number: 2154
Gerrit-PatchSet=
: 9
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revie=
wer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
Gerrit-CC: Pouria Mousavizadeh Tehrani <pouria@freebsd=2Eorg>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Comment-Date=
: Sun, 06 Dec 2026 18:12:49 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Comm=
ent-In-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--smZdjsCntVA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: R=C4=83zvan Cojocaru=2E </p>
<p>Pouria Mousavizadeh T=
ehrani has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?usp=3Demail">Vie=
w Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;=
"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/networking_freeb=
sd=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154/comment/76f19c43_122aef5f?usp=3D=
email">Patch Set #4, Line 29:</a> <code style=3D"font-family:monospace,mono=
space">    /* FIXME -- add on-link support: iface is ignored when gw is set=
 */</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: =
10px 0; padding: 0 10px;">Done</blockquote></p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">This should fix it=2E<br>ht=
tps://github=2Ecom/freebsd/freebsd-src/pull/2516</p></li></ul></li></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2154?u=
sp=3Demail">change 2154</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2154?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I601454a511c9aac4f37d8629b1692266cdbd6885 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2154 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 9 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: Pouria Mousavizadeh Tehrani &lt;pouria@free=
bsd=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sun, 06 Dec 202=
6 18:12:49 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Ye=
s </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div sty=
le=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--smZdjsCntVA=--


--===============8487324500071904722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8487324500071904722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8487324500071904722==--

