Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217EF606A31D
	for <openvpn-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HVd2onvN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A/MZ0tqf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=IO97JULM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Em1+fcd9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zgIXLWmrPX5nFCbj7ZIaz1U1FscM+QCypTTO/vkKet8=; b=HVd2onvNILR0yu9r4xWIBJvjZi
	k8jdtQfIKHwQgvIy4fZ9OwvdPv+xwnfeMmv8l6wpW4Zil0rx0mobci60hHvZ6TVcuYAPsyEEY8mOm
	+NiJqoM3xWVK3xTFd9X73TvSYml2H1uyVNwnt9XBJ/bVPYTLfl2CvgrsLPXWXcOdV4HE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeBbz-000000006tc-3pat;
	Thu, 17 Dec 2026 13:33:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeBbo-000000006tQ-08S6
 for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 13:33:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NkrRCnfxsV9CLkYeotbXYCAXX2QInSTTe6xAVKmwRJ4=; b=A/MZ0tqftxY0ckW31awJ+2uBbV
 hCm8+RYm4Jie2wtR8p+1LjAUCQ3ETTs+R6XkfmRGCpY2pJl8o+/bduLEAWbFYQbLy6BiC39tvK/wV
 2qroTShfdiX89v2m8FmAZlEsa32Yho7fQn7WT1jkeMY/qkoyyt4aZ/LFabrNgHzanueM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NkrRCnfxsV9CLkYeotbXYCAXX2QInSTTe6xAVKmwRJ4=; b=IO97JULMHWcOyhuxzhJsmoMX+2
 DmJsfZp7dTJI7///CrGIZuAPu1mizBFoP8iqFfonURne9KnBCaI8yFh2anIi6CmKyHPdo1Ocac830
 Hae6hxI7i4i7wxgEJtnJHflNxEHAloVY5mi1cjeag1YWkyxJlec5DG3HJxd8JhtKoSNE=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeBbk-000000000ls-2IrR for openvpn-devel@lists.sourceforge.net;
 Thu, 17 Dec 2026 13:33:23 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so6192315e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 17 Dec 2026 05:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797514394; x=1798119194; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NkrRCnfxsV9CLkYeotbXYCAXX2QInSTTe6xAVKmwRJ4=;
 b=Em1+fcd9bBuOqPa6OvRanYqL4LzxiEv+Y8WKlGKQZfrCtzBPJCw+8X+hRfNZLSFUqq
 nyrOj34n16AYFYcjlKUindnHS0NxeDadVar/d8l/vTkQJiWZwipI7yq5bkR6ZId6dcn7
 Z5n+lI7evQ4MnfmiJ5Zuei9ynTX4tSzwIvJOhI31wSFDJ6qb0cYXA+cgZQHWsRBBZJvS
 vCmZ/VLufTqQtnnZEYZFq5kkHxsfnB1b1POXquxbI0XBFWvjL0dkKk6d2lLn2fxKeKHu
 DtHhTUmduNl8QSQ99RXkIxbG7vTqgWUutXWj+jICdL0wyqki/LjQJ+cLeTmy6x06yRSe
 NMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514394; x=1798119194;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=NkrRCnfxsV9CLkYeotbXYCAXX2QInSTTe6xAVKmwRJ4=;
 b=qSYRboULn+0H4D4h7zstY6fEv8M+nE5eZ/ec2zTc1+cvlz3Dc9RVLrKTiAZvoiFuXL
 LMB56C5VF8lc0xKM7RXkyd+qEvbY91+f5hNkEqparapmC9e/0sOWdYJwE7zWIYB1O2XN
 lFumC3XB3XCOourXaZs3yaNRq9qAEDxs7BKInUZw6t2c2xi05+yasUNjxeoGokLwwhHP
 NPX7l8vSTpGA04YdtqSgXwusa67ZXiZUk1vcppbOlyJ8zjqL6H5LN8TD717+MbGBP4bJ
 zNhyxL6mqxgo3vxHTi7A3lDUQDFbEQS0qRkPoJuxy6sJ0QhKhE9b+v3inacHCOqZOqSV
 WDSw==
X-Forwarded-Encrypted: i=1;
 AL+hErHlUzWCtqHs+EaReAzZi4G01kOUXcDgg29zWv+Fa+fqDTM0YX2DEIq3NEMBQFzNx5PSrG4GXeNtz4mqZbki@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFQhOL6AGeucCVzuOfg/aLtMJJrO2X969HnMZxYtDoDdI/umeXA
 UgWcDwWyZ3R+OrNc8JbsXuf/zH4XNPT+c3PpmiSFSNZFL+1HpLg32T4Qb1G1H/1RYTkUysLHyDR
 a2v32TbqqVXrcHnapNYE4avRe5KiGZBRmTVKVsozmA4/Aihljv7F3qB2tnix5DNQJM1BN
X-Gm-Gg: AZFdTZeE9tjqbQeGTF3m9RPEMbqhp1c1RpSn1mhvM/i17+h41cprJJQTPSu5mwEMZCZ
 gDNuC/YmzfO9MzBFlLjF24r11W4HFA23xj/DDVMef6aUl+AI5sJqtxdHJMV6erYHFDT+kISk+8M
 NsuvfIQIJx1PKc/isBkBJYcGnYmY/ThqdOe6OUqFczekqFF8ZhRgourIxntPfI4M+V8W2g9Y0p2
 3bCQkBGq65lIkEm3/+LyxIqzsGzU3fj4YhlAND+62fdhXCUYqlTyLaVLSUJEtfx3qIhc39Q/pqI
 l8cgT1aCNqr9dqI821npjQ20sz+7GwCZr2Wp3B/mXg7IOBgkABHlp9fjbj5Euwl9RRUSzTKJKpd
 OGo2HcNemrSoLYPBYVzgu4ZhEhklr1pTYOiFZ3pDo+GRn6/h0xQQ/q/XUsqClHXu4Q2AFu2xAof
 9d5DM/kiGuUYmYdC+RcC/kiptFWWYisPUeQORcYYDEQoNgqxLG+BNYhrtrhJCEOfM8cCSJ5EXa6
 QNq27MbiBQ655rL5HXeA3OXczCbIlxQQlUUwTTeGdIfW3pv3txl+HgzFQkd1V6xLdGwDX6u/TvH
 N8wC9m7B3Y7wcwrLzou+toj2lOScr7pT04gWnZI1AOVb3Sph8VnUeLeUTEh6EQXLvIzGxKUsZCB
 sz7J7VS0o0nxn+eNl5BiMQAhdZsheD5Yddqwe2/HL1MqZoSNeZ5s56I7XxMK3VPVlkGd7gdaZs6
 2A31wlkM5Fcryd+YZdYvPDk5zCG3KYw04klQen8es6Jd0DQw5h7cyVKEtwv1E=
X-Received: by 2002:a05:600c:a08b:b0:4a2:a9:ed87 with SMTP id
 5b1f17b1804b1-4bd9e0ca99dmr35511735e9.19.1797514393800; 
 Thu, 17 Dec 2026 05:33:13 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9287041fsm112757195e9.1.2026.12.17.05.33.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:33:13 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 17 Dec 2026 13:33:12 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a959c
X-Gerrit-Change-Number: 2420
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2420?usp=email>
X-Gerrit-Commit: 2b4f2f3ba13ab4a17bbefb68e74243c9b56b7e34
X-Gerrit-Comment-Date: Thu, 17 Dec 2026 13:33:12 +0000
In-Reply-To: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
References: <gerrit.1796998439000.I4dded6a840882d7753d71abb399e7ee4b69a959c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTk4NDM5MDAwLkk0ZGRlZDZhODQwODgyZDc3NTNkNzFhYmIzOTllN2VlNGI2OWE5NTljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <142a55de9028ef5b7e0e24fb9e0e1deacf14efd7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeBbk-000000000ls-2IrR
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Bind probe
 sockets like the connection socket
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3772014565239427557=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3772014565239427557==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HaScn7NTyOs="; charset=UTF-8

--HaScn7NTyOs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov=2E

Steffa=
n Karger has posted comments on this change by Lev Stipakov=2E ( https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail )

Change subject: probe:=
 Bind probe sockets like the connection socket
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review-1

(8 comments=
)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment=
/fc1054df_0758e9fa?usp=3Demail :
PS3, Line 17: are closed before the connec=
tion socket binds=2E
What happens when probe replies are received after the=
 connection sockets binds? Will those be silently ignored? Or will the logs=
 fill with TLS Error / Incoming packet rejected logs? If so, can we either =
avoid that, detect it and produce better log messages and/or document it so=
mewhere?


File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2420/comment/98cdd6f3_fbe9ddc0?usp=3Demail :
PS3, Line 74:  =
   int sock;            /* index into probe_run::socks */
This index-into-a=
nother-struct was the smell that made me think: currently the data is sprea=
d over multiple arrays (targets[i]/results[i] per entry, socks[k] via an in=
dex), and the single-probe-for-same-address-port are stored as copies in ea=
ch target: the owner search copies request_id and the reply (and 1748 copie=
s sent_at and rtt_ms)=2E Looks like these data structures need some more th=
ought=2E

Maybe make probe its own struct (socket, dest, request_id, sent_a=
t, reply), found or added like probe_socket_for() does for sockets, with ea=
ch entry pointing to its probe? Then a reply matches exactly one probe, pen=
ding counts probes, and the owner loop and the copying are no longer needed=
=2E

Also: doxygen syntax in non-doxygen comments=2E Either make it doxygen=
, or just plain probe_run=2Esocks?


https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2420/comment/7912fab6_a3fb0773?usp=3Demail :
PS3, Line 198:  * needed=
=2E Takes ownership of bind_addr=2E */
Not really resturns a socket, but an=
 index=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/2333f08=
8_d205e841?usp=3Demail :
PS3, Line 203:     const char *local_host =3D ce->=
bind_local ? ce->local_list->array[0]->local : NULL;
Can't the caller pass =
local_host instead of ce? It already does the same lookup=2E


https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/8a655d0f_7a0c894c?usp=3Demail :=

PS3, Line 247:                 ps->bind ? np(ps->local_port) : "");
Nit: t=
his is really hard to read=2E Maybe split into two msg() calls (bound / unb=
ound)?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/6b00e236_f=
a35b5f4?usp=3Demail :
PS3, Line 401:         /* An address several entries =
resolve to, from the same socket, is
_and port_


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2420/comment/567b91d0_2432952d?usp=3Demail :
PS3, Line 5=
12:         /* Bind as the connection socket will (see link_socket_init_pha=
se1()),
This copies the binding rules of link_socket_init_phase1() and reso=
lve_bind_local()=2E That's inconsistencies awaiting=2E Can socket=2Ec provi=
de one helper that both use, e=2Eg=2E one returning the local host and port=
 for a connection entry?


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/=
comment/202b5102_8a126af5?usp=3Demail :
PS3, Line 536: 
If the above remark=
 doesn't already reduce this section enough: this function is becoming larg=
er and larger=2E can we split out more into smaller functions with nice des=
criptive names?



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2420?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
4dded6a840882d7753d71abb399e7ee4b69a959c
Gerrit-Change-Number: 2420
Gerrit-=
PatchSet: 3
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan Kar=
ger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Ge=
rrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Da=
te: Thu, 17 Dec 2026 13:33:12 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labe=
ls: Yes

--HaScn7NTyOs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov=2E </p>
<p>Steffan Karger =
has posted comments on this change by Lev Stipakov=2E</p><p>Patch set 3:<sp=
an style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; paddi=
ng: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"=
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420?usp=3Demail">View Change</a=
></p><p>8 comments:</p><ul style=3D"list-style: none; padding: 0;"><li styl=
e=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2420/comment/fc1054df_0758e9fa?usp=3Demail">Patch Set #3, Line 17:</a> =
<code style=3D"font-family:monospace,monospace">are closed before the conne=
ction socket binds=2E</code></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">What happens when probe replies are receiv=
ed after the connection sockets binds? Will those be silently ignored? Or w=
ill the logs fill with TLS Error / Incoming packet rejected logs? If so, ca=
n we either avoid that, detect it and produce better log messages and/or do=
cument it somewhere?</p></li></ul></li><li style=3D"margin: 0; padding: 0;"=
><p>File src/openvpn/probe_client=2Ec:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin=
-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/c=
omment/98cdd6f3_fbe9ddc0?usp=3Demail">Patch Set #3, Line 74:</a> <code styl=
e=3D"font-family:monospace,monospace">    int sock;            /* index int=
o probe_run::socks */</code></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">This index-into-another-struct was the sme=
ll that made me think: currently the data is spread over multiple arrays (t=
argets[i]/results[i] per entry, socks[k] via an index), and the single-prob=
e-for-same-address-port are stored as copies in each target: the owner sear=
ch copies request_id and the reply (and 1748 copies sent_at and rtt_ms)=2E =
Looks like these data structures need some more thought=2E</p><p class=3D"b=
locks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Maybe make p=
robe its own struct (socket, dest, request_id, sent_at, reply), found or ad=
ded like probe_socket_for() does for sockets, with each entry pointing to i=
ts probe? Then a reply matches exactly one probe, pending counts probes, an=
d the owner loop and the copying are no longer needed=2E</p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Also: doxygen =
syntax in non-doxygen comments=2E Either make it doxygen, or just plain pro=
be_run=2Esocks?</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2420/comment/7912fab6_a3fb0773?usp=3Demail">Patch Set #3, Line 198:<=
/a> <code style=3D"font-family:monospace,monospace"> * needed=2E Takes owne=
rship of bind_addr=2E */</code></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Not really resturns a socket, but an in=
dex=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"ma=
rgin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
20/comment/2333f088_d205e841?usp=3Demail">Patch Set #3, Line 203:</a> <code=
 style=3D"font-family:monospace,monospace">    const char *local_host =3D c=
e-&gt;bind_local ? ce-&gt;local_list-&gt;array[0]-&gt;local : NULL;</code><=
/p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wor=
d;">Can&#39;t the caller pass local_host instead of ce? It already does the=
 same lookup=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2420/comment/8a655d0f_7a0c894c?usp=3Demail">Patch Set #3, Line 247:<=
/a> <code style=3D"font-family:monospace,monospace">                ps-&gt;=
bind ? np(ps-&gt;local_port) : &quot;&quot;);</code></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">Nit: this is reall=
y hard to read=2E Maybe split into two msg() calls (bound / unbound)?</p></=
li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/6=
b00e236_fa35b5f4?usp=3Demail">Patch Set #3, Line 401:</a> <code style=3D"fo=
nt-family:monospace,monospace">        /* An address several entries resolv=
e to, from the same socket, is</code></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">_and port_</p></li><li style=3D"m=
argin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/567b91d0_2432952d?=
usp=3Demail">Patch Set #3, Line 512:</a> <code style=3D"font-family:monospa=
ce,monospace">        /* Bind as the connection socket will (see link_socke=
t_init_phase1()),</code></p><p class=3D"blocks" style=3D"white-space: pre-w=
rap; word-wrap: break-word;">This copies the binding rules of link_socket_i=
nit_phase1() and resolve_bind_local()=2E That&#39;s inconsistencies awaitin=
g=2E Can socket=2Ec provide one helper that both use, e=2Eg=2E one returnin=
g the local host and port for a connection entry?</p></li><li style=3D"marg=
in: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2420/comment/202b5102_8a126af5?usp=
=3Demail">Patch Set #3, Line 536:</a> <code style=3D"font-family:monospace,=
monospace"></code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; w=
ord-wrap: break-word;">If the above remark doesn&#39;t already reduce this =
section enough: this function is becoming larger and larger=2E can we split=
 out more into smaller functions with nice descriptive names?</p></li></ul>=
</li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2420?usp=3Demail">change 2420</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2420?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I4dded6a840882d7753d71abb399e7ee4b69a9=
59c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2420 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffa=
n Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lstipako=
v@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Thu, 17 Dec 2026 13:33:12 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:no=
ne"> Gerrit-Has-Labels: Yes </div>

</body></html>
--HaScn7NTyOs=--


--===============3772014565239427557==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3772014565239427557==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3772014565239427557==--

