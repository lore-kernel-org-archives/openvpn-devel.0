Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ED6606A332
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z0Fou7Yb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fDUMgLVw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FGP7TEjj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HAaujE3X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wynUMR5zDy2J70h4N7IdKr04W2cvMUdhEPMxdH5WqUE=; b=Z0Fou7YbJCECVZoPk+AsLPqLLH
	8Yd75APMI5z04xkK9+cxl/6GEX9Mz3bG+KPRrTupTgy/bKxq3kxj3IE1dT81vCbbaMcRABxzcPpnc
	S3yXwBf9GmHnkqLKdCQGiONHdjCVKi7n8r1GPxRT2DIf8p0gWDKai0FZy1+wFsGknVG4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xetog-0000000025E-0L6J;
	Sat, 19 Dec 2026 12:45:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xetof-00000000258-213o
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:45:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=//0Kgd+sJlOxueLf0TfWQMBIkjo4PUjXClaJPwrTxTA=; b=fDUMgLVwwY+EAxygnMwWzKxP8U
 7nAYXuBtc74hJj+3nWAyWxBzYwrabuROnqnfA7CMGBhV/1T4Xa3dCMEFCEzGYAx3eu0LBDDPK0ksp
 iw6EwBgKgvfo2xXm+dD2A7xY1tPk0BwgKcouhC9auvO1a8cYZPAdIZMxiN+x2yg2WnG0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=//0Kgd+sJlOxueLf0TfWQMBIkjo4PUjXClaJPwrTxTA=; b=FGP7TEjjed/L6BimtqsJRRopeo
 SPqo2p3XAjNJrvkZ3mxtBZnFlMdZjRwpLn8ltfzpGJgpIsDSimHSefu2bhRXia6VP1UzeiDPes8nm
 WtqqnWlLhALHZzIxvyF/IoicwPkb5zC2bD8kesKL085z5tHSsUc5AEXD2N7+w/JnSacQ=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xetoe-000000001Yl-2lPj for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:45:37 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ed8035aad4so838780f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 04:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797684330; x=1798289130; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=//0Kgd+sJlOxueLf0TfWQMBIkjo4PUjXClaJPwrTxTA=;
 b=HAaujE3X6p9KYf7i3Mlyh9lrpaiErSyqKOEvmC728Gm5B3z+efKrM7uO58MLmkMluW
 AcCYZUeA0FxlRdzNaptT9fx9J59PD/cFm5v5Yt4r/cMJg1v94d5UYefk2/cTF48mcxok
 B7m1f7heKTg5xNgAM6yeXvLNm+k7pxd054O8Pn+9Z67NcBDkzHkMlAOeeymNH38Kt11f
 KmFxpepB7qtFd6dX8pXMxChy8Yi5pr4IpWI4U6a7LzFqHSoWwPwdrOptLeuTWwbUv6IN
 mOaRiDN9D333xmhRzxHeFZNBowOYfgDvP0WQ22zKxWFAvFXRA6o/V4/RGi48A0lS/J4b
 PzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797684330; x=1798289130;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=//0Kgd+sJlOxueLf0TfWQMBIkjo4PUjXClaJPwrTxTA=;
 b=m6y2t0M/r8YFjxhTYxI6BtR3I1ZCPcqlZdNB2XV577BoPdmEx8F1wz55vMqTumAvJY
 ltTcypsvykKlH8l2N8l4fbbDXGOoyE2fLtLFXJcP8ZBskngdtTF92cXndc/uy+onpDuN
 851MmkTGw1xWXOa1MZLPrrDDtTwA2T8CSxtfShftATsAHsCPL9gufG4PoIhCzqxP6KFD
 smqq8OpH/E5aOvj0yjmeEbx4WPEQo9a0C1sNADfg5gu7SdKllbwus/VvCJXuh6o7yxsb
 wRp6BS3kOZ24hMeDSqh7THuAnBlVzMvVthVUhhl4+Dz+fOmmOUC3O/GHfKVnTCxV2qYQ
 000w==
X-Forwarded-Encrypted: i=1;
 AL+hErHWkazIxVEGucU2fosUIU/nXBTzLnA+zHEi3M9glTyjuJVGJDHpvXQgsZPQfZ7i438C3JAmCptoUjYDyvpo@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE7frnOM+YgZ+AFDx6hfAMRA8fAc47B/0KIkV4XwDL19ix+HjLR
 N4Q2VpQ7PCyDlc4gOvOAb+Vb0wds6s4F0dL9l9IhgVscO3mNG7Dhb0hiAC3KjE39hpXzTsjRgHj
 gf9B8TK+RwigZo4i/1SkVL9m+q7wKdBAdhoTqib4m+RGeCOjKxSNXdTA4xOq+yCv8oJUYlKA1rT
 1kgjpUSg==
X-Gm-Gg: AZFdTZehXTa9H0kFDwh6eLPnLZziQKGnBsvruMRcnqFcFNqvaix/m3NhW6OJpmJi2jV
 CO1xC13Tea+uH6hg4nIdI+F8lKuy9YhE8TuktE0oHvOYXfTn7/6LE5Sbpxo8mhWZk3dSsjLVzze
 sEQZIoNHC6apIqm/iKxdOBgz115BiK6vh2fouqydHWJKBtXg8pLL7KkxCaexAeSllrVgUkHKYxK
 dd1tlDtcnq1iN5L9ThLo8TSqNoyQIvD9ZQCG4fqz9Alm+UHcBiv4Kd7WRR4YoRmkk9j6TVMd/Xe
 xfSSq0oqwEf2S3jwv/w5zyz50noJGvCboID3RkesOjpV7EKFmzCbzgWBxWm6YIUHDOgM82eQpou
 LIiIKfBAumbOVGAwH11XM6ETT+eK1b3S/WGqwXohYWiEgpLvSaHugjcmwnv4yLF+an0LdStdex6
 h6fmIzEkKS8JrrgzzXu3RLsISgzwmc/cRdhCm36a5mL1Cu+WN+4gnGdfCL4/WMhJy9dZW91vorQ
 MuZhUE0UiS9LbJnc9gveJMoSs8druUlRk022YrPRhpaErJ2y7iUpjBI2vLIMhXXY+vQFFjuJKoZ
 dsT5WXJXLXH2wtSVB6cdH9pDmXCJop1k/gXsI1xV0J1eT2z8wbdDa7XcbYFU/atRWw3qwcZDIn3
 gX1yxNFAih7OYDLsqyc9mXVexr6rpyo+e2kPTXQ36THqR3m8bt7hSy54VSooTkFRxycEXUSdqF0
 jNy05VhLYSNCEMBoB0OoZhQQTr61ktwph47O2QnvHXPIRxce3de9G6rpzd8M4=
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id
 ffacd0b85a97d-4eef7b76ee7mr1973091f8f.55.1797684328550; 
 Sat, 19 Dec 2026 04:45:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eeeeffdd1dsm3315916f8f.54.2026.12.19.04.45.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 04:45:28 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 12:45:27 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 65e5a79ef0ed9c6659a25b91310e75359f681360
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 12:45:27 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6b584ba82069142b06dece5545381a325942f1a7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xetoe-000000001Yl-2lPj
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5630514682172362948=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5630514682172362948==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="M7NZdLZgVqk="; charset=UTF-8

--M7NZdLZgVqk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Hansaem W=
i=2E

R=C4=83zvan Cojocaru has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change=
 subject: Keep credential, key and config file contents out of stdio buffer=
s
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 2: Code-Review+1

(1 comment)

Patchset:

PS2: 
This looks correct, but on=
 deeper digging it's not accurate that  unbuffered reads only affect "small=
 files read at startup"=2E `read_config_file()` is also called per client c=
onnect via `options_server_import()` for `--client-config-dir` and `--clien=
t-connect` files=2E

That can incur ~4100 `read()` calls for a 4 KB config=
=2E That's not a huge deal, but still something to think about=2E

An alter=
native here may also be using our custom (stack) buffer instead, something =
like:


```
char iobuf[1024];
setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));
=
=2E=2E=2E
fclose(fp);
secure_memzero(iobuf, sizeof(iobuf));
```

Giving thi=
s just a +1 so that other may weigh in as well=2E



-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
=
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 2
Gerrit-Owner: Hansaem Wi <han=
saemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem Wi <hansaem=
w@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Dat=
e: Sat, 19 Dec 2026 12:45:27 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Label=
s: Yes

--M7NZdLZgVqk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Hansaem Wi=2E </p>
<p>R=
=C4=83zvan Cojocaru has posted comments on this change by Hansaem Wi=2E</p>=
<p>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; ma=
rgin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1</span>=
</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Dema=
il">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"=
list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;=
"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2448?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">T=
his looks correct, but on deeper digging it&#39;s not accurate that  unbuff=
ered reads only affect &quot;small files read at startup&quot;=2E `read_con=
fig_file()` is also called per client connect via `options_server_import()`=
 for `--client-config-dir` and `--client-connect` files=2E</p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">That can inc=
ur ~4100 `read()` calls for a 4 KB config=2E That&#39;s not a huge deal, bu=
t still something to think about=2E</p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">An alternative here may also be usi=
ng our custom (stack) buffer instead, something like:</p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;"><br>```<br>char i=
obuf[1024];<br>setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));<br>=2E=2E=2E<br>f=
close(fp);<br>secure_memzero(iobuf, sizeof(iobuf));<br>```</p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Giving this =
just a +1 so that other may weigh in as well=2E</p></li></ul></li></ul><p>T=
o view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?us=
p=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mail filt=
ers, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">=
settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMess=
age"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vie=
wAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/=
></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec=
 2026 12:45:27 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments=
: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</=
body></html>
--M7NZdLZgVqk=--


--===============5630514682172362948==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5630514682172362948==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5630514682172362948==--

