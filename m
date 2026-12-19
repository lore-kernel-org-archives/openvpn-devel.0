Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF430606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AnKW2pOU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hivECu5k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=M4/3rZXI;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GOAf1lhm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=epwjMWe3B8OFChugo1rPS6GseP/A8zvroD5w96ZRh4w=; b=AnKW2pOU0ffVs9/EjQ4nIXsZbw
	QVofKUOxE8tKXxPeW1VIk8ac1mjwlNtzQ8r0vrZvNYX7VoCfg7gM7F7KnBw/yXWEw5T8H/OS4RnFR
	EdtWK9aX47UHcWQyE/yf0l9nU/hAd42hCNVmiNB7zyWMf6sXFPnxqF5QDz33GAniFsbI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeoZL-000000007pn-3LOj;
	Sat, 19 Dec 2026 07:09:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeoZK-000000007ph-1UwO
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:09:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yQEhC9lxewjihC1bMtsiX+vYLe8RnIK0X2qSUOlxjrE=; b=hivECu5kUjK+StkdxOSd+HW5vD
 uSlv9B6OKLPDEMk0WAHYexoKqegzz6q2cFg+3CNXquwiIx5adPE5y+rObaoeT3lBwHNBTDt3FnCXW
 bgb7OemJaP+237LFcPi5ozQ3ajWzLPCY+SGNoBm8Nd5SR10fRLo4C1GwVTo0Pr2VV/co=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yQEhC9lxewjihC1bMtsiX+vYLe8RnIK0X2qSUOlxjrE=; b=M4/3rZXIdZYTb80xEw/dkBzqGT
 4ovAE+N7rCvLbV5XI12CZAsijimZ64KIJZzIyJ/0DRLp4edHa3cA5n/tDHwhFZd1oI4FYiEr+uQ9R
 F6wAjihwnal0tleKlxa8Im/uUW4yRGrKLlWjdhKEuCrLRz4S9mgw4Fz/yIloCiOd8TwM=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeoZJ-000000004k1-3Fqo for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 07:09:26 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so1567262f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 23:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797664159; x=1798268959; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yQEhC9lxewjihC1bMtsiX+vYLe8RnIK0X2qSUOlxjrE=;
 b=GOAf1lhmBRV+9ZFlz+6ikUzwyirCtjhUL5bZGTTLbML0aKYRviOViFs3OLzrKYwTnS
 mUYfVAiaOp9TrAE+HaWItS8Fk9mdrcp3JtEOetr11vxC6oxERHqTGEoGJCuJ+onySBeI
 0bDizlszRrerTD5opCKNAkAkli3qmxa1Lsx42WJyDWB5WcJnCwB+Lz6zhk4C6jTq8S9/
 wcRROed3DfMmvkoNEkU2F+rEpu1mCpnBNnd4DSKoJjbWjTwS8ybLRaBgzp7nZBUC4t9d
 fjR3jfAOfKxoJHdNwj24LDi280WvgttwAXhRua7mX7BSqkp6F44JtEwDVNnrcBp8SVL7
 gnFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797664159; x=1798268959;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yQEhC9lxewjihC1bMtsiX+vYLe8RnIK0X2qSUOlxjrE=;
 b=27hzesBxPw/XvLdXwnYpkBNRYHhIeK5eib3E3gL3+piqeXNe8Y6wo7X7+mk3toh/nU
 mIg0j216NSDTsPCrpPT2kCA0uD+n2jOiRO4s3+aH6hx51GDJ7wQN1d1jqw6syYRgcVlq
 RRf1A9hlhRODW2qOqP1BB1/H1V0LD4ZP3594jKgz3BI/tIMp7Gv0Bkd2aqWC4/CL+13F
 AmuP6pxETA9vhO2n58wc0PZg5wSNkeuObnPu8ZdS2H3WF/XESZiyk/K2/JsI3URcrsxD
 JN5ss6DXTHdO84LxeVxKTyd+5xOGRbkCviJUQ2ssGB86qMvXALNEV3tmqHTz9Eni7ttV
 AtOA==
X-Forwarded-Encrypted: i=1;
 AL+hErFPNRtIrrO5/E/jY3FREJkmrWmIpLHXp1Cc+XBfyR/Vw6RxIrLB40kAMxZF37KSIKuiYKlDOJqrFFvvukkL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEkdo9TSz7WVdoPn4SssbyZcg7aOgIyKRcpYXgJMDgJQbHkRBUa
 pTyGdQV20SmP2rfCoRNK7/CdnjI5hGH0b8Hz4v5G7KaInLNwBjCslbU6A1X5OD8Aq7h/drhTMJm
 GDqEM0KapCP+zXgjDAcjZ226r2FN/nMlUM1GvtG7bgJxT1JkzPju6dkHgadZV/e1Q62GM5rgWIv
 cHoDD4Dg==
X-Gm-Gg: AZFdTZcJgOwZmYn2XWiX1EIrqE8puQVSz2Qo3V5zFUzaCLnO0rSXMDZj5X2Ilj0u/Rt
 FTSAxf4CWoiVTnuFZt9ap4xbieDibC9kqqiBcU3L/ZxYq4meaL2nurPQRguSzhYrWO83BxPGpqL
 jGAQp406njugEI+QlQStFRhiZytRztPonPiJApBGmWLijd2fOFSG0tknp/TatzEzbGGhihm3bvr
 LRlOcj89ccnlJFFGz600ag5w5dkZUTbSbJF8TnTHHGDSV9MPwM3fKSE3nb1K0fApCxCcB52BnnR
 oj6QnFLAhtQ08kAa6HAGiCkMzzr/gzlrEXNgvBbSASuDwPN25W3Gy4WECOnpL8SygoXkgxePAhx
 pPx4RKbyQq78BWXtRL+XjQigH7+lXlT3BGmjITyOG3zA6zxoANymnaJhgsz0UBX8+YSzseS1A/A
 UQvlvAVd76G8I8BDsyGRVj1FywDtXVn8ZkOiNhKq6tj6uUzkG5JFfQjo5hRB6xmZL7lsUpCmwu+
 9ExUjTo8LFeeJVc5yF7j3GCxIAf1jDMUH6E+BjkVNC8aC8Zmoo2uTe2QQdT29URd84KKQAVP/s/
 x8eDuNnWrA/ZBr2kSx1x1Yfr1kNFOXVLtoXCSAcdRV9lR9ut09PrcnoB9GM9h3YGmM/h+1gBnc8
 KylJeXjysQOuy+txuPuYpbKBzdsRpmMD+a4ZvZ+Wr0Uv6E96atcuXSaKkMDtNHRD/jupZkaZOqc
 WlW0mKPjaydenF/qDXtW45d/tLOcU3rg/Su/zx+GLnYo67w3+qx8CkelYP8I0=
X-Received: by 2002:a05:600c:4e54:b0:4bd:afed:266f with SMTP id
 5b1f17b1804b1-4bdb2546ce7mr11008635e9.15.1797664159091; 
 Fri, 18 Dec 2026 23:09:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedaad6e5asm2484621f8f.0.2026.12.18.23.09.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 23:09:18 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 07:09:18 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: d9eb7165a775aa7ce7eeb8e3ee6e2d229ce82d75
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 07:09:18 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <0dbe0ceee12aad2359f5f4ec8946f776d05616b1-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeoZJ-000000004k1-3Fqo
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8055330944434626485=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8055330944434626485==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UEzPBSO3Jsk="; charset=UTF-8

--UEzPBSO3Jsk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

R=C4=83z=
van Cojocaru has posted comments on this change by Hansaem Wi=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change subject: env_=
set: Clear the temporary copies of an env value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To vie=
w, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
To uns=
ubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf127847bc196673=
2b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 1
Gerrit-Owner: Ha=
nsaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eor=
g>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 07:09=
:18 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--UEzPBSO3Jsk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>R=C4=83zvan Cojoc=
aru has posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">ch=
ange 2449</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2449 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem =
Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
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
<div style=3D"display:none"> Gerrit-Comment-Date: S=
at, 19 Dec 2026 07:09:18 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes <=
/div>

</body></html>
--UEzPBSO3Jsk=--


--===============8055330944434626485==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8055330944434626485==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8055330944434626485==--

