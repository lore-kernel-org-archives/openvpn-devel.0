Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACD6606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 19:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Pt0tfME2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GuQtn8ju;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=f4dvJtFe;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HHm1kE9W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77eLqVoZhWsYlx8h/h4vnfx70UJwLfyA8I/m2cZxG8w=; b=Pt0tfME20OhdVp2CLZDMKGrmYR
	NTDABZ+GGQEOZHKcsoSXdaoT+dL8r015Wa+On/PgilEtHcRGJf57q0xM+192Nc1QV6qQzeFl3BHQB
	3qCoN1YleTzkfnmwOHjoWWuxqKyVl/fYG85/gp4YVfBQu9DB6dwerPvkNTgAIWjlwO0M=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhAzC-000000001NS-19dI;
	Fri, 25 Dec 2026 19:29:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhAzA-000000001NC-3scd
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 19:29:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N0RYXggkt9JkbK8CzAxVhE8LhIrcSPaCZOdxLLZLvHs=; b=GuQtn8ju/bTMzxbrE/NMkot4hx
 c6/W+S6yS72u/DWKdOsTqd2GneL1R8YJMMmb5jrYEh4ZQo2kV9BqttskuNl/q0ujBpuKt0KsygcLp
 ECwQy2Q9PlzMYYDGhmqm8gLtkcWtUni6tLu35BJIJm+PbCCwp5oSpAiz8FwtURzMskAs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N0RYXggkt9JkbK8CzAxVhE8LhIrcSPaCZOdxLLZLvHs=; b=f4dvJtFerdR5BzHwXZKP9gmCYg
 B/ABuYnc+6Z6kqBiq1HstKBdXjs74StSDi1ggboDO+LNu/ML882e4ezAcBre4/S2GzTRn3LBcqNcd
 WVB3WMz7lw7Z0+x1Zhj8BseTaT3HF3qmrSg5HRYeFJoi2Bewo5LnfSLi8rN3BXwzA9+4=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhAz9-000000000Ag-3y4U for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 19:29:52 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso2167658f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 11:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798226985; x=1798831785; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=N0RYXggkt9JkbK8CzAxVhE8LhIrcSPaCZOdxLLZLvHs=;
 b=HHm1kE9WozuZNubD0AsdGYBdeEnlmBvyxTjQJ5WCJObTPBdus0/cCo7OBAuIWOYSbl
 nevwqAZ+iKStZuAGfKZCbNBehsgo10C6Yjd5icSZVfl+5wBLL/6G3ruj73pEWkrwqRky
 ZeiOg8hFlaTvhYqM8pkjxdzRi40NmuZExX3YW/UzoT1yGGBn/G1f0QJ5TJCoOW8Ra0Is
 ECkZqJeoBazl58h6k2sbqNK/G1A0WP/Tg8fJyVQtTPBbBKzU8K6cBQcanJbmrk8dOBR2
 rpWX93a00Jj9gra+LIvNiRqRfp3euFVJpVLSgljue9BN8f0mm2Spkl13B1SIdkeKbVyr
 JqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798226985; x=1798831785;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=N0RYXggkt9JkbK8CzAxVhE8LhIrcSPaCZOdxLLZLvHs=;
 b=NEAxnvbkyNQ7gXTmElP1lVWq2PGgOO4XhIUgYV9Yls+AnikUhgdLz4pTsfY8+OMraH
 v2CK72mMxgQOuqI1w1UNkJH8M/ZYOdsuMXy+FhkoX/jHCcRRnMWb/ucb08ezzNBcjzU/
 QB4QqUhJZ0+dBUra6qn9WHpn6D7UNtQJ9t8e3hvxeg7hw5h+0WfishKLvQ06K/7nltWc
 9GtEVfsihtQ5DW7iBqBT7pTeGbHpD7cmcNwvtPwPhhSm0ikJvDsjoKXjPlUrsakhltmT
 RC9u+wKLfH5IdeYjGNmoJcAALHDaLB+MHyEL44X1MRZkXM/P1ZMIoRWKP63xM6AcPXyI
 +EAQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE5jgNzg5ZK1OvWoNSLFkCL7s4pGDFpotkWOXD3Q5Ke3Y0MR2Dao4pi6NsB0IqkQMnitRe0zWfSXf66/4+G@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHl6eyIigPdieeWVsJ8jOmSzKviQ/McqUQSTJF6z5+6QM09sjwW
 CiHaot15Y7X7yJiSDyeXQjX7ovc86mgQmzDhiWAWxR9L31rFBHB0OH3MBLRaqIiUI8xiAsUBB29
 3/Ac3vewg39Cr5yvh9gKCr6O5K3EwxpQBcxLdTOT4qsbBC4dClSQJqsj80RDKlNQZ1AxRmfvOwD
 LD1bHTIA==
X-Gm-Gg: AZFdTZcqvhnTONrSNqPYeipHhw16zytoRk2vqBdgAGV35PxlwpTves9Ed3AEHua2afR
 yn/+UrbcD6cipbv5d+9koc2uKLkAyR+XcfiRbwCo/34wnZ/t5W2I5kqOEyeuHnASShzYE08dXFa
 wlVSeH06gNOWGMqCFg8OK0FsUDCbxoO45VWOTDsAm/pmK7PkyjU97wKViXVlQ7NA48L5X0WPEA8
 vm5UQGMHJ7s/8bDy5uiw2GjJbQbTNrBzigGnDKv5Eh+eDg6FgDOzq9Z3TnJVfBRaMaQy4nzrHUI
 7Iy0tjPYgNtWzChNlSpSsNsmn8sxRmUpg484Mp64JEgxbpTh9QZRxB3DNUrA+3ZRI9IfUyZs+W6
 fzMrkwhpb2R33uAONQSoL9XeSxKeyWchzwEJwyLmNWdhXku0+7zP3ZHjg3AQB0cXHeDvSD6cfuN
 1DPQY2ptkEe4qwbcABnd0hWnthsKahYJBCXKQiqKxZYCnF8v/IzmQzVm40b9kw7KHI8mZxGu7ir
 v1W1+Zj/6wdCXRS+W7mJgVvCgJT2aNauFqM7WR3XjZ+qAj23RPscPaaSzq5/mqengaOD2Llc0+C
 OEJRKtO/a6zwCskGClRu/uWKrveP/x2im8XNrEitk3FR5qMkAzkfkVceHd9CAnie2i7ku7y0G98
 2/V6Jipy9dfeqDHKBsgRmIz2T+8J3vUPFyhvstJ1jyXkqFSqI50cfC80qnMmluhd5KfG5Gselqt
 oncL04RNTOifJ5t/L3uqIhak09gyDWlGNnIX5HOg==
X-Received: by 2002:a05:6000:2c01:b0:4f1:494e:ce5d with SMTP id
 ffacd0b85a97d-4f1494ed5ddmr13013463f8f.23.1798226985159; 
 Fri, 25 Dec 2026 11:29:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a620sm13325745f8f.2.2026.12.25.11.29.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 11:29:44 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 19:29:44 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: d9210f686b5349e0ad8d3048729006ac0d6c8033
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 19:29:44 +0000
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <196498622f679cb7a55a983137d6b2d2430eff6f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhAz9-000000000Ag-3y4U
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
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8128729439136877535=="
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8128729439136877535==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZxHkP9kBiyY="; charset=UTF-8

--ZxHkP9kBiyY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Marek =
Zarychta has posted comments on this change by Marek Zarychta=2E ( https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail )

Change subject: Add =
--ifconfig-table option
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E


Patch Set 3:

(2 comments)

Patchset:

PS3: 
Thanks for the exc=
ellent catch and the explanation! I hadn't considered the importance of kee=
ping the distinction between an unset value and explicitly selecting FIB 0 =
because it always defaults to 0, but indeed, in the future it might change=
=2E I've incorporated this suggestion=2E


File src/openvpn/tun=2Ec:

https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474/comment/73ff1aca_bfc3339d?usp=3D=
email :
PS2, Line 1138:     if (tt->options=2Eifconfig_table_id !=3D NET_RO=
UTE_TABLE_DEFAULT)
> If the "this is not active" flag is `NET_ROUTE_TABLE_D=
EFAULT` (which is `-1`), this needs to be init [=E2=80=A6]
Done



-- 
To v=
iew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To u=
nsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenvp=
n=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: o=
penvpn
Gerrit-Branch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285=
826f033f103c2
Gerrit-Change-Number: 2474
Gerrit-PatchSet: 3
Gerrit-Owner: M=
arek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=
=2Eedu=2Epl>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Fri, 25=
 Dec 2026 19:29:44 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comm=
ent-In-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--ZxHkP9kBiyY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Marek Zarychta =
has posted comments on this change by Marek Zarychta=2E</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a><=
/p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"marg=
in-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474=
?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">Thanks for the exce=
llent catch and the explanation! I hadn&#39;t considered the importance of =
keeping the distinction between an unset value and explicitly selecting FIB=
 0 because it always defaults to 0, but indeed, in the future it might chan=
ge=2E I&#39;ve incorporated this suggestion=2E</p></li></ul></li><li style=
=3D"margin: 0; padding: 0;"><p>File src/openvpn/tun=2Ec:</p><ul style=3D"li=
st-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;">=
<p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2474/comment/73ff1aca_bfc3339d?usp=3Demail">Patch Set #2, Line =
1138:</a> <code style=3D"font-family:monospace,monospace">    if (tt-&gt;op=
tions=2Eifconfig_table_id !=3D NET_ROUTE_TABLE_DEFAULT)</code></p><p><block=
quote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px=
;">If the &quot;this is not active&quot; flag is `NET_ROUTE_TABLE_DEFAULT` =
(which is `-1`), this needs to be init [=E2=80=A6]</blockquote></p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p=
></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343df6778236e72858=
26f033f103c2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2474=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;zarychtam@plan-b=2Epwst=
e=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Marek Zarychta &lt;zarychtam@pl=
an-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-CC: =
openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Fri, 25 Dec 2026 19:29:44 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Ge=
rrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--ZxHkP9kBiyY=--


--===============8128729439136877535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8128729439136877535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8128729439136877535==--

