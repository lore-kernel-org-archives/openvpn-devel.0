Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EFB606A337
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dhpJtauk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nKREvQuk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=G8K7/W3Z;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cbKFMJEN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oWYkgGYIJZJiyMUjRabj3IsWbZBS3Q1TNZz6jQqQeUo=; b=dhpJtaukDyB/d2lQAR1P+oOnqT
	lu1Tjb0Hq3UPnQKelnmnmmjLWQ5C29qozKUDPfAm6bqwqtYR8soBRfDrmG9D3esNkeLJNPydBL8iD
	3bb1K2WkFLDsIpgQvxQq4PO311YjMBG1bZzIEKlXDm3rWVsrPEuk4CEBRQ1sjp3NYzL4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYhjJ-0000000077I-45a7;
	Wed, 02 Dec 2026 10:38:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYhj1-0000000076j-1B2h
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:38:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wClqzyGUyFrLT2Kwu0lEPis29/apVbrciy1iljtSRwg=; b=nKREvQukNjir4Uh33L98zl0NII
 SjNM214Ynife73cgGL/gd49XIs1bM8qBz00qNh0cbLxKdjucYVtlxxpKXqfXwT5WZobQLT/+tMNvT
 OitG7qUkxVFCdYE8ah/BKgLHe/qtbwn3uJs2f7BJ7pmTAKAZe+2AJd71EsgASY/FYrLg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wClqzyGUyFrLT2Kwu0lEPis29/apVbrciy1iljtSRwg=; b=G8K7/W3ZU/ko5g0PZmsMdKEJ63
 J6EAvwlH4QdxXjH+WDoSX925cr0q9hQKr/BXzS5rDmC6YggmkIrDj5zGsCL+ohaGr+IYBckUAPNjp
 XUDEQW5LMQw6X5vZUi/wuth2u1+d9u6GVtJoiOpBr46LORdBzogCWl0zEKdK/bD2UZmQ=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYhiu-000000006bJ-3OiO for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:38:06 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so11543297f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 02:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796207878; x=1796812678; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wClqzyGUyFrLT2Kwu0lEPis29/apVbrciy1iljtSRwg=;
 b=cbKFMJEN3K2g7D+2GPMsEIcFFrvogNI1cVVv3dv0EXS2hJl/cytBlXqk+tdxzq4stC
 CfzMP6c8Ng8zKI+I7PgjBQHfTB/SXqd3C9XNKVk1b5AStgGBv49H3dW00i5sH+nZmlYs
 A4tm8xoZmHo5uDCycaqeQGpDpu+PIpauL3qIje6obxAW8WYzinOImPaC48KIexqEBPmt
 12uFV2W85tTy3wlF/Tbnb/iDXicXMS416pyQmdKGApc+r2Ky0ryzYMhbPkJKfBaJYzMQ
 /hkRiguAG5K8i1nTUYoX6NYO9s0aiIDbGbPX4pL6KYSNJOdbc+SSUBbg5ciXFgumc1M/
 Hjbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207878; x=1796812678;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wClqzyGUyFrLT2Kwu0lEPis29/apVbrciy1iljtSRwg=;
 b=wLThyojaCCiZTYzn3nFc9urX/kGnrSfMtTEGZPgArjEya2nit6S9TNN1UDonw3GsfT
 QqaactzOFCv/Dhc694L+nKM83TJFMPYiyE1vMSxRmTg9KE9b0JRuJvGqJCok+QVWBKXd
 zQxqOEJW+gXTTmvTfgb79i/zMHdH4FF0yBmiablo5EiKNJEkXG02cBU/1wgsL5aGkIGI
 0L/Y4O6K7sa0Ad2dDhhn8nQ4oGYrtAR3F2r2sqTtyKgsyTjAr5Iu/wX2AkuphnG1fSTA
 WcX6b6nTVAKsdi44rM7zpMxyPZ/MlzUKEJ6/2XivWTU8K1N9AxyH8VYTUx/5SUD4ni+K
 1MbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzPQm66NWFbpRpJY1lO/OSs16NGSrQv6xn5AYfir24cSs/45+AEJBT6RLyg7v4e1KqeDidq+7cNtFNcW5G@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+weRSug1Ut4UoOo0zAceyW6hLCWQtlewSNxBEePVfj5lGnuxN+
 Ujex0ysLk4RdcNTcMn9UKPjup75f+CM3YxqbLcEkdYgtXVAUuAY/YDyDbZUiEEOL2t1o/VFArU+
 elg39wUrJ6rPiQnqYHS2YBPkqD7BCmLt4DozKvoHK4JMnLkotCiqzieqybhzql07m/uF1fPmbgy
 ZDnyq8Lg==
X-Gm-Gg: AZFdTZdxN60id80Mcxa2upxr8q591o7wYVHn3s38wLUzo9sukYRWeT8kZUW+zmzGPgA
 aJlJZPRvm8z8M5AXJaDB/qHha3qhZRUuTqr0t9oox8IwJCDueQkc/gABEP5CNAbiV6IIPbEYRZK
 TECn9V8UFxQFjldbvbObRa435OXv4urH7WXYCsD27io4ldjjSmankZmhReRLDdgYM8fKVyD7aE4
 EhwWeEVZjP6TnWOese2UGJi5IT6HjCdUcVD85xCKDcb84jddW7HNAS86taalFJbFbszCjhtNFBj
 4qoBWBl8l/UPQ3EnYILG++qj2lvfoW4qr9M162rFbpINAWD2Mq2Mz4ITnc+BKvS/bsdyoFw2Kt9
 Zak4bVfk9zbmsAwMNBGrg4kYDaq/9ndLWagNBbUDCjTST3psWUWBy/FWkq/rUll5HsjzcVPCq/H
 KH5uSf9CIu6m1RJP8JnTd37Sn52SbJVBFU/8idgKy+BK/bcev26O1jnplq00T+UXByccgxqj6iU
 mMzcX513g25N0ebRe8PIHul6W+jLTDtq5bxtJ9X2Hxwi357d/X6prowFN2vYr6q/kpRYjwhQwhC
 rPTsOP2szrrQ5nw26zTeaTj2ZyLqTtDDMqfMkpl3O+bORtd9m4kzyawgec7VyiLLQC2FuNbvfJc
 A3ukgiOlpCv7XecgPeHwQ1+5OFlPNkk5xC8VNXKCbO+rA4gH8abBKGDvya8TMeAcSxFNzIMA5fB
 SjOURSQrqgt0x61g==
X-Received: by 2002:a5d:64c9:0:b0:4b3:f000:1bdc with SMTP id
 ffacd0b85a97d-4b3f0001c13mr57703269f8f.45.1796207877683; 
 Wed, 02 Dec 2026 02:37:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3882sm75030323f8f.49.2026.12.02.02.37.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:37:57 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 10:37:55 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 04bb5c581e382bb4839c365c520f010b92285c40
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 10:37:55 +0000
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a0ea54dc1c3c28256cd72d40a5fcf1ccf47e8bcc-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYhiu-000000006bJ-3OiO
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: don't let
 compression corrupt queued broadcast packets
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1548949732860404503=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1548949732860404503==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="leA+jLkO1+Q="; charset=UTF-8

--leA+jLkO1+Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail )

Change=
 subject: multi: don't let compression corrupt queued broadcast packets
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(=
1 comment)

Patchset:

PS2: 
> tun/topology subnet/active "comp-lzo"/client=
-to-client
Something like this should coax it out:


```
# server (netns sr=
v)
openvpn --dev tun --disable-dco --compress --ca ca=2Ecrt --server 10=2E8=
=2E0=2E0 255=2E255=2E255=2E0 \
        --topology subnet --dh none --cert s=
erver=2Ecrt --key server=2Ekey --duplicate-cn
# two clients (netns c1, c2)
=
openvpn --dev tun --disable-dco --compress --ca ca=2Ecrt --client --remote =
<srv> --nobind \
        --remote-cert-tls server --cert client=2Ecrt --key=
 client=2Ekey
# trigger, in srv
ping -c 5 -I tun0 224=2E0=2E0=2E1
# observe=
, in each client
tcpdump -ni tun0 icmp     # plus "write to TUN/TAP" in the=
 client log
```



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2377?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
8d424804372707a23fdc6fe77163cffabf72ea00
Gerrit-Change-Number: 2377
Gerrit-=
PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date=
: Wed, 02 Dec 2026 10:37:55 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels=
: No
Comment-In-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--leA+jLkO1+Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2377?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">tun/topology subnet/active &quot;comp-lzo&quot;/client-to-client</blockqu=
ote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">Something like this should coax it out:</p><pre class=3D"blocks" s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><br>```<b=
r># server (netns srv)<br>openvpn --dev tun --disable-dco --compress --ca c=
a=2Ecrt --server 10=2E8=2E0=2E0 255=2E255=2E255=2E0 \<br>        --topology=
 subnet --dh none --cert server=2Ecrt --key server=2Ekey --duplicate-cn<br>=
# two clients (netns c1, c2)<br>openvpn --dev tun --disable-dco --compress =
--ca ca=2Ecrt --client --remote &lt;srv&gt; --nobind \<br>        --remote-=
cert-tls server --cert client=2Ecrt --key client=2Ekey<br># trigger, in srv=
<br>ping -c 5 -I tun0 224=2E0=2E0=2E1<br># observe, in each client<br>tcpdu=
mp -ni tun0 icmp     # plus &quot;write to TUN/TAP&quot; in the client log<=
br>```</pre></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">change 2377</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I8d424804372707a23fd=
c6fe77163cffabf72ea00 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2377 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@ma=
ilbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antoni=
o Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Wed, 02 Dec 2026 10:37:55 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-L=
abels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--leA+jLkO1+Q=--


--===============1548949732860404503==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1548949732860404503==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1548949732860404503==--

