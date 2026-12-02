Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759D5606A33A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BcNqRdTp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SxcFuupI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IxhMgP5i;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PTRVlonb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+7DiXA33v5djjpgH7YV4k/OK5pCbvAAugc/6y4afxWE=; b=BcNqRdTpcC4KA8Vr3+vAGG8y9w
	VRO4fwo46Vw6VuwfFAbNZny8wOqSUHEFZhk2MoYvCrH1KAqJ6G0QpxJ3siWAh48iwqHXCo+JsYRdB
	K3PWlWuFj39+tkNpdHzA9+47oWM4oa2EJV2kaO4swY5zgAdf5t1yb3n0bk5x4//+U7qs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYhsp-000000001Uw-2Kqv;
	Wed, 02 Dec 2026 10:48:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYhso-000000001Uq-2jml
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:48:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XsF8A/mwphLpAqAtEzQoEYZSNrLim7alvWvd9KoUWXI=; b=SxcFuupI2Q1JAx8nCWCpsA/g0v
 SCreWFz600Ne6aYzaaMsP4waqt5KrERfXoUp1MVPyxncdO9XsQgVVhRoJkFZGd5+1AE7OV7WqUWMi
 +qmsF7XEKs0FL3guqT0DyXjDOb2u1ulUX8irt+sL6gQadyu2PzeRgQ4KY6roj3eppo3E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XsF8A/mwphLpAqAtEzQoEYZSNrLim7alvWvd9KoUWXI=; b=IxhMgP5i4vOgcyaMAx/CZfSipZ
 q0f/Kl95MFHBAFYQSI1STKAdQF/bns3EkndgBrudpciRQacqvCs4gXtHISL5ZkjSwXmuP1rykjxSH
 crG23nT9O4UD8VgVZqbsetYP95wO5fjEVbOJMbGc/5GPALHmwy83rPoPgbYpeCvAyVEI=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYhsn-000000007Se-1I6V for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 10:48:18 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so119601205e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 02:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796208491; x=1796813291; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XsF8A/mwphLpAqAtEzQoEYZSNrLim7alvWvd9KoUWXI=;
 b=PTRVlonb6BtIou5Tx4/MIsAnA3AuSHoQIwAx/POrXBcs08tnY0k4VbXZikB5Tt/HMl
 5cYu3WOYcMI1amLBjn2fzpo+zktgZem09oRmR6GQdBIPgPviuIYdbkTIPG8qx+rwOPyX
 +tF/0IUZ5xLaNn/DSzGUxUoGSyyTzClrotNmUG9FVmh7Cl3M5Dlsy5O+ok63kEcKSSby
 MczuvahuNDrUqUYp4mFb2adiHaTzkucguxtpeupZOezAs+gJLLy2T01evfg+3ZlPnnUa
 y4lA81SAw9oKWOey2VD1CJCYUp7WGz7h70SnFiS3784zRtU1FF642B0Kj7ONwjzmqkwG
 D1EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796208491; x=1796813291;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XsF8A/mwphLpAqAtEzQoEYZSNrLim7alvWvd9KoUWXI=;
 b=t+R2ZTEL5ZZEHLGDokMFc7xllLiozzuMYjs2N0reCRFpUBjWb/t/WRVhFtT/KkE56r
 B/IVxuKjNnmskxQxnle+0qkkvyAeR5HsqUrwmwAd1nxPmsVqLLDbvPZOZmqtgIVlozDu
 CXdvHbzyx6y4XDfIRrFn4jMI3ZpDq3kcZ7v2WQSwzAQ/OPDPbuyaAUpTQK8eJbujSxAj
 /ETZ3H7u97CXy7ts3ExL2yxNhjysaYaU9NFCnMOdexVrBXJsSJp0thwrp4jEkCLxAXzq
 FkuojgHpLM/XAH6ajCnOe9w3hK/AQXRSKcFjPyjjSTH1GGIcH4FhdWqJ6OHiLLYki0Fe
 TwWA==
X-Forwarded-Encrypted: i=1;
 AL+hErHTsKXjeGM6IhXc/9vK4qy9nM9Cf6dtDW83fHic/fy3OVW164Lr/LZHvwkWPMomBvpCGGBHMbgnVQc18EEO@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/sht0NlwEi/TbOn88fmYd7NjB1FLdHbtFcmyTAr8TzBZTN5lat
 H2nQWJTr38W8vzIFHz+v4CuquUo0aMmOjgniH0cHcNoy1YnooQ+yff+5WWGpvv/Jm143tehp5Zx
 lVF5rOQsktQhelU2rojGrIrm1xu63OALHFaKni6HMoCs+8O4abyggzDqhaeBckEKIjUOR5nzgIp
 PsohD+4g==
X-Gm-Gg: AZFdTZc1NwZarpeTxrUUyGSg+ck/Bj51NmpSzQMLzsU4wYSq7A+s6KKrAMGX1+oheIJ
 K6r/zrQvq2NRTZ6ClezifED+F+pt2Gpe99hvmnDOTGa6du05WqmbKwJzxzk4JYUp0XGUqDhQDGP
 MEVPynPQ3aECi1hYBLtb0I5eQEMJAhHccfWoL9GtalCo9l3camBjQ9usnIkKCtERnzUz+1RzOin
 KdJpfYZCvTkrFMZI2gfZQgJUL7mIK+P4OV6U+ZpyVmebvt0f/XuJ2oFeHgv7RuofgMEbTb9fep6
 NrrYnFBn2hapR2S66kfYQf35mIwHnQ+iEWdwMOzHM6JcVKdaiguUVMTKKN1QQeWLoclPwT8T3XG
 Fegn9bsDxp3iqOxTtbCFaWMKphScTnJSoHysTN75ZMVfmggZxEZOM+uk64GUScWaqiApuc5KKc/
 tyfsAXC8wdEaAdeozpTpri7P0fPvZdeacvzWp23CbMhLvL1OS0g0ERxYauCYnH4+LS5zuk3xUVv
 1gldMb0Sx51jqbRey1mpuGgUCacuYOkPcBr1bSK2WaECxe3f08iY9PCOytIXr+7Bt97zbZHzLdK
 qGUOVSzgoG207ynI6MWlZLSvAY/F3/fAhH6M937qFWv1a0BFpExJR0fWrhKGlP4fmenJrDh9hgn
 hyTxnAsDjZq+MMjV8lSk5PRztkoACe6PukGA7LqcLzafaTUmm0gD1LzKdHkVbp1DMjoNGo2Wbow
 vBwTevoXWiq+uyw2o=
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id
 5b1f17b1804b1-4bb88929c63mr716720795e9.18.1796208490544; 
 Wed, 02 Dec 2026 02:48:10 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884a15absm1005557545e9.9.2026.12.02.02.48.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:48:10 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 10:48:09 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 04bb5c581e382bb4839c365c520f010b92285c40
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 10:48:09 +0000
In-Reply-To: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4fc87c2ecb0089985b4ab51906353269576ab002-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYhsn-000000007Se-1I6V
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1072477901591671287=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1072477901591671287==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fSUFyKKaI1M="; charset=UTF-8

--fSUFyKKaI1M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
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
> Something like this should coax it out: [=E2=
=80=A6]
This is exactly what I'm doing, with 3 active clients=2E=2E=2E and =
this is what falls out of the ping=2E=2E=2E

$ ping -I tun2 224=2E0=2E0=2E1=

PING 224=2E0=2E0=2E1 (224=2E0=2E0=2E1) from 10=2E204=2E3=2E1 tun2: 56(84) =
bytes of data=2E
64 bytes from 10=2E204=2E3=2E2: icmp_seq=3D1 ttl=3D64 time=
=3D0=2E719 ms
64 bytes from 10=2E204=2E3=2E10: icmp_seq=3D1 ttl=3D64 time=
=3D6=2E76 ms
64 bytes from 10=2E204=2E3=2E2: icmp_seq=3D2 ttl=3D64 time=3D0=
=2E709 ms
64 bytes from 10=2E204=2E3=2E10: icmp_seq=3D2 ttl=3D64 time=3D7=
=2E33 ms

so the two *BSD clients receive the packet and reply to it=2E=2E=
=2E (the linux client receives it according to tcpdump but does not want to=
 reply)=2E

Client logs ("Data Channel:") confirm "compression: lzo"=2E=2E=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8d4248043727=
07a23fdc6fe77163cffabf72ea00
Gerrit-Change-Number: 2377
Gerrit-PatchSet: 2
=
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer:=
 Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2E=
muc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Att=
ention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed,=
 02 Dec 2026 10:48:09 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
C=
omment-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Comment-In=
-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--fSUFyKKaI1M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2377?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockq=
uote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;=
">Something like this should coax it out: [=E2=80=A6]</blockquote></p><p cl=
ass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">This=
 is exactly what I&#39;m doing, with 3 active clients=2E=2E=2E and this is =
what falls out of the ping=2E=2E=2E</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">$ ping -I tun2 224=2E0=2E0=2E1<br>P=
ING 224=2E0=2E0=2E1 (224=2E0=2E0=2E1) from 10=2E204=2E3=2E1 tun2: 56(84) by=
tes of data=2E<br>64 bytes from 10=2E204=2E3=2E2: icmp_seq=3D1 ttl=3D64 tim=
e=3D0=2E719 ms<br>64 bytes from 10=2E204=2E3=2E10: icmp_seq=3D1 ttl=3D64 ti=
me=3D6=2E76 ms<br>64 bytes from 10=2E204=2E3=2E2: icmp_seq=3D2 ttl=3D64 tim=
e=3D0=2E709 ms<br>64 bytes from 10=2E204=2E3=2E10: icmp_seq=3D2 ttl=3D64 ti=
me=3D7=2E33 ms</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">so the two *BSD clients receive the packet and reply to =
it=2E=2E=2E (the linux client receives it according to tcpdump but does not=
 want to reply)=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; w=
ord-wrap: break-word;">Client logs (&quot;Data Channel:&quot;) confirm &quo=
t;compression: lzo&quot;=2E=2E=2E</p></li></ul></li></ul><p>To view, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">cha=
nge 2377</a>=2E To unsubscribe, or for help writing mail filters, visit <a =
href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I8d424804372707a23fdc6fe77163cffabf72ea00 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2377 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-open=
vpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Comment-Date: Wed, 02 Dec 2026 10:48:09 +0000 =
</div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div sty=
le=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:non=
e"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Comment-In-Reply-To: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--fSUFyKKaI1M=--


--===============1072477901591671287==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1072477901591671287==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1072477901591671287==--

