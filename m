Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F52A606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OhGiObgX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e9f4Rctc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gh9Hf+ZE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=K1DC7x4c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nAM8i/FN3sfQYYsWx6H0z195L9DbUvUDgI2g5IY6yZ0=; b=OhGiObgXNjxDCYegP2+nZVKSHl
	YvdFwaYxERGs/7H7pfNkJC9oTYnnoe8L+W+SGgioEQ5BvhqxKU0g4mVwt/jBbiZlAXPPoi3PtFQLA
	9HNmxRSPUhSCS78fdccGzfRyXCktDXkyeC8GknknEUKKh+V7HIH0DQGHrfZLzIkISIrk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh8gX-000000004zN-17gZ;
	Fri, 25 Dec 2026 17:02:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh8gW-000000004zC-1amB
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:02:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ct5Ye7kV8s5S7rfOsJqDhrDH0siqtEEa6965zRyRjdc=; b=e9f4Rctc0d2V5VlT3TMTZQUJm9
 Y8C+15p5fAUGomyGyXSN3yKvvLMn7UZZSNlJS7aGgAro9L40PsAKlwuz6MJG4dcU8eCpSiXOY4qh0
 FTCgMEPLk8vM8PdaEkmCPgFNh1WOvAjLJ74N7vM+2J//r1xof0ZF2Qtr0s7RfZZjuxak=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ct5Ye7kV8s5S7rfOsJqDhrDH0siqtEEa6965zRyRjdc=; b=gh9Hf+ZEYjPh+uJ3SBhJ1vsvKf
 Arhmw+nru1aBNZqGCrdIVV/y+wxq2FxS6NP+MCQiivXUrFEk2R5wp/yPTY7PJr9JAv7GmpnFMdD+f
 k1YRqbIF2gdut+7uaXVY4fUUAEdJVMiknj4pmJaEriUgZ9qf0FcAEzW0yl7OpwKhMBqU=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh8gV-000000001pz-0D56 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:02:28 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso29085735e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 09:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798218140; x=1798822940; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ct5Ye7kV8s5S7rfOsJqDhrDH0siqtEEa6965zRyRjdc=;
 b=K1DC7x4cgJMW/2jvEjyybei05LcXZUL+frdiMDlCv82n91W2Tu8VIaVIN2aVqRaGb8
 E6DQH+4neYvcR/Q1IiumRPlJpV/cjr7QCGyt81ubmNpAAZZG1tv03ndCD1p0NnWHP4Mu
 Cnb4tFEy73D2syK1vzqh76LfQyl8iPKNHr5S9slivKwTjPC1EezdNG8wY8c8NG+R9azc
 ov9pdeM0GE+SDdF+RP5VV9NevIlbl/94Y1JDG+jyMEARS7ZjgP57CgVwqrVLXrFZzJIY
 RPAmAGiODxGubnVYrs01fN0jmUipZJ4RmqJhbFs3HFmeyLWEjUe+tyZsaylMhwO8LRB6
 oF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798218140; x=1798822940;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ct5Ye7kV8s5S7rfOsJqDhrDH0siqtEEa6965zRyRjdc=;
 b=agMsj5eBn2yZl9zI5ugxuymuO7w5Bh9wba+8GFzkj+PIC6MzYGz+oPAmqTl4MkKXXI
 GYNPO/rEx0L3Op9lZyP7vrHEY76rmx/1PbpbX6DK2Y2AdHPCaZ+msW1KVdjExqbCp54P
 iMDBfINYUkE0WfFmTf1uAc22+yvbZ36PtMu9XfATKthvMbrIRJ42zeyYdOOlzW5kAN7B
 Nn9OzTd0EHsfkV+6UTW7XYnL8VM7czt7HEVO+NbT7psRYV2u8CH8TcwMVb5V2jE/yZeM
 iYgWUU/kF4/WSLiQYA4x9ckQWD9YO9ReXQmlp7TJCiri1YExuUbFASAu1Sn6V8bjwaSD
 9Xyw==
X-Forwarded-Encrypted: i=1;
 AL+hErH8UxPUG/Qqpooobr8KIfnLPp5G71bVJGVQ6W+i/kYtfAai2sK/hXPyh9XNewsSCAXMPj3dXrgw+rdSZe7o@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHarxkhQA4tzOzpW5UlK3d3ecPHyyhSAK+GpTvf/EX/0yLYTkKs
 f/YbvHY6PDKDRvQCMVJcfAbGizHT8NwOgktN/3u8qP9oOurE+kbJw8SG7XxIKCXPFT8ctrgKoRT
 G8XFR8rqlwEqSImgcgDfX3LnpjDCgADF1kFQNicxPavPsCjw9pDVHAajzNuzsOfWLNI+YLbTG6R
 WfAhswAg==
X-Gm-Gg: AZFdTZezyo9lgfvDYTHE04VMsRDWZZqxxuKoR2/U6jTDeTAEX3OMH5gsNoPb1yUBQCO
 coygAFXojCJFstKaYwvkCDMmTnHKqId53qGaxZqozZ1Vg4KNB6cvjNJgWSeSmxRJVGrJzKZ0j6E
 hbMyC1ZufkMUlIQv6sOvqVg4h98slzptZMHXtWAbPN7tRVEngKojexAJ2TCbUizK95ZEYujPqTT
 GbGwPX5EjtkBRGYyqfn7ACQ6cIfPX/8JY7LJymJPLlARSzjOtce4sIJypzTi+G4jiFwtkWnwbYs
 7a+mPPN2Nan5lFpvK2nhyLlcRaujx002dB3HPyd07i9iP9G4yeOAxABVCZJAiC32N9aXI3b+qfT
 LgOaKwdkNIAMLEo9ZXzJULs0ZyVjmhQagQnwXx2Nv40pPwnzqiF5qE2BPYQBVawVhhyJTuWR0SS
 5+46cAXKLj1jR9e65ngl+c+9k24YR+207DjJjUwSHzf29tZxRcW5as5s7dx7HImMBFMgdBJFFuy
 u87GfUQQXUNsgWl03wmpFlnBp03BsW0qxtTAodJVLNvQ5IYBt+KPlw1QlsWR8SdE9g/d7xj10rq
 UMVsXThRB37DxnXf9mTjatn5IIP6CwzayBU2GsdYdWZ00vJlnEJZ7IxklZjSuk1zCoiV4MjtOZQ
 5H+FMOSl8RZaZg3xE1NfnZNV7CuDWtcu2+YPhClHXEMR9OaUThDIx8+tLI5Lmh0+PiC/BK4J0bP
 wsSHPwyUCLC025jDC3SDwco6vteer3U13Vs8yeDg==
X-Received: by 2002:a05:600c:37c3:b0:4bc:1bc8:d17b with SMTP id
 5b1f17b1804b1-4bdcf8e856emr230072535e9.29.1798218139835; 
 Fri, 25 Dec 2026 09:02:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm466925315e9.9.2026.12.25.09.02.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:02:19 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 17:02:18 +0000
To: Marek Zarychta <zarychtam@plan-b.pwste.edu.pl>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 894808282cc802c0ee81b23b0e05be7d5f662ec8
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 17:02:18 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5cac592906d533c6951002f2fa1f95e20b35bbdb-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh8gV-000000001pz-0D56
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 zarychtam@plan-b.pwste.edu.pl, openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1959055227450363394=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1959055227450363394==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="KgJOG3Zos4Q="; charset=UTF-8

--KgJOG3Zos4Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marek Zarychta=2E

Gert=
 Doering has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 2: Code-Review-1

(2 comments)

Patchset:

PS2: 
Clos=
e, but we should really initialize to NET_ROUTE_TABLE_DEFAULT=2E


File src=
/openvpn/tun=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/=
ca3b7ac2_7d68bb16?usp=3Demail :
PS2, Line 1138:     if (tt->options=2Eifcon=
fig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)
If the "this is not active" flag=
 is `NET_ROUTE_TABLE_DEFAULT` (which is `-1`), this needs to be initialized=
 accordingly in `options=2Ec::init_options()` - just adding

```
#ifdef TAR=
GET_FREEBSD
o->tuntap_options=2Eifconfig_table_id =3D NET_ROUTE_TABLE_DEFAU=
LT;
#endif
```
where it alphabetically fits should be enought=2E

(We do th=
is for the route-table-fib - differentiate between "not set", which is "-1"=
 and will not lead to adding a "fib %d" to the route statement, and "0", wh=
ich might be desirable to set in case OpenVPN is running in a different FIB=
=2E  Now, I'm aware that for "ifconfig", the FIB the process runs in does n=
ot apply, but it might be in future - so we should keep this symmetric, and=
 be able to set "nothing" (default) and also "fib 0" and up)



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e72858=
26f033f103c2
Gerrit-Change-Number: 2474
Gerrit-PatchSet: 2
Gerrit-Owner: Ma=
rek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gree=
nie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=
=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Comment=
-Date: Fri, 25 Dec 2026 17:02:18 +0000
Gerrit-HasComments: Yes
Gerrit-Has-L=
abels: Yes

--KgJOG3Zos4Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marek Zarychta=2E </p>
<p>Gert Doering =
has posted comments on this change by Marek Zarychta=2E</p><p>Patch set 2:<=
span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pad=
ding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Chang=
e</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2474?tab=3Dcomments&amp;usp=3Demail">Patch Set #2:</a> </p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Close, but we =
should really initialize to NET_ROUTE_TABLE_DEFAULT=2E</p></li></ul></li><l=
i style=3D"margin: 0; padding: 0;"><p>File src/openvpn/tun=2Ec:</p><ul styl=
e=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 =
16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2474/comment/ca3b7ac2_7d68bb16?usp=3Demail">Patch Set #2=
, Line 1138:</a> <code style=3D"font-family:monospace,monospace">    if (tt=
-&gt;options=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</code></p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I=
f the &quot;this is not active&quot; flag is `NET_ROUTE_TABLE_DEFAULT` (whi=
ch is `-1`), this needs to be initialized accordingly in `options=2Ec::init=
_options()` - just adding</p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">```<br>#ifdef TARGET_FREEBSD<br>o-&gt;tuntap_=
options=2Eifconfig_table_id =3D NET_ROUTE_TABLE_DEFAULT;<br>#endif<br>```<b=
r>where it alphabetically fits should be enought=2E</p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">(We do this for the=
 route-table-fib - differentiate between &quot;not set&quot;, which is &quo=
t;-1&quot; and will not lead to adding a &quot;fib %d&quot; to the route st=
atement, and &quot;0&quot;, which might be desirable to set in case OpenVPN=
 is running in a different FIB=2E  Now, I&#39;m aware that for &quot;ifconf=
ig&quot;, the FIB the process runs in does not apply, but it might be in fu=
ture - so we should keep this symmetric, and be able to set &quot;nothing&q=
uot; (default) and also &quot;fib 0&quot; and up)</p></li></ul></li></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?=
usp=3Demail">change 2474</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2474?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2474 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: Marek Zarychta &lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Marek Zarychta &lt;zarychtam@plan-=
b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Fri, 25 Dec 2026 17:02:18 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: Yes </div>

</body></html>
--KgJOG3Zos4Q=--


--===============1959055227450363394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1959055227450363394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1959055227450363394==--

