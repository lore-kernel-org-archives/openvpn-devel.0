Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5201606A329
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MBbjE7q4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IbEzqelk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BkwgWcl0;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=K6nIUM36
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sa5qijExWV8JlXX5ViLJCn85aKZACCPurCfURRxbdvc=; b=MBbjE7q42ToD4XXbwH25TAj8Qj
	xUY3X0XVHtyeTSC6PVIrqjXe7ukk2E4AxR0zWLyQl5hNmes7g/jn1KBHhlqV+0ECyqrOzfNmN/xWT
	YDggxAUmAftoCvU0hvRsCfKq/hbXh1yDALxCGg4HAbsb0ZKTK8COxfLLB4Dzx2UzSf48=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbd7Z-000000003dY-0og8;
	Thu, 10 Dec 2026 12:19:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbd7Y-000000003dS-0Xr5
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 12:19:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+Rp9xjDcBSw/SywJOg+KEr4kzSHmvcX8UKbJxVbuAo0=; b=IbEzqelkjXIQdoPezXaoaiSD+O
 XPzuok0/MepwhlqQXUMngMCHVXZV5twx08IympxVkFQl21CLRKn5V8WGn6i2dQLkmGFmbKOZeqPrS
 fOqoVfgOcMRoCGDLu2nV5kwId6seIS2UEbFHBE+nE6i6qvvTbX6PxOlJit8UlzoLi56g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+Rp9xjDcBSw/SywJOg+KEr4kzSHmvcX8UKbJxVbuAo0=; b=BkwgWcl06qDY2sCdbCN7hIYURB
 /SJr+1Q/pCMwH60lo4d/havNDSgvI5vihTKbsEvPf+SE8DbD5lqCagRgHx0TEEhDTdWI1bQV44O+2
 uMTMe3lHaU7FmWrwh3+v9yyByDH9uvOtA2p0MFazoVmX5uQnakAVEBZW1fxv+C9CSTKc=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbd7U-000000006in-0Jlx for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 12:19:36 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so429287f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 04:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796905165; x=1797509965; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+Rp9xjDcBSw/SywJOg+KEr4kzSHmvcX8UKbJxVbuAo0=;
 b=K6nIUM36XGvBUGROL/E3fbNMbc5+KvtvbLw/r2Asf3KKIImrr6BLB4wVoebOrKQpsH
 JEKguSnHCdxDJYU1Kvw4fF3n5u5OVRJ4XeXmo/Tl/Io94kBV9WeD/GLKsCkRp42UBsRT
 9hwGcWbZY3Gf7JqEYM7Y/xk9FBEijmT/GBVLYwj7y5YtlJ9SZa640txmE3BfkELQNLx4
 Rs9Z3MtLcKDksDdadAY05Qt91fKZ0kfhZ7LOF3JxKXfPd7a6RlO9s65Tkx4n5WR4ER98
 zspVLL0FILaNa/lI4L+v0l3/o4xWidjEX67lw4jRXxbp6i1OiN0fJNiPJGu7njxChHCW
 LRRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796905165; x=1797509965;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+Rp9xjDcBSw/SywJOg+KEr4kzSHmvcX8UKbJxVbuAo0=;
 b=OzIo0KEr2g43MsreDuweAfQ+vm2z737ygswDLy7PqLilKmCXBQYdLXVzLOiv6zaT71
 XokVssUkWWS7YEJYqxczqynC6syCq4ITUiqXCuoSj3jypDtZNrbf5R9hLnX6LRCgMhKZ
 53eMREhnFXDFpMDdchvhkIjPPQ9Tz+VXfsDUGXRbzLLOZojYZgUi1ZuO6KcVuZvARUxN
 exuwX+lbWS+WCO4usLJa9g/oGeHNus7N2My5cCCmuma2hi1FbPQoV5vtni1IvcLBkhhu
 3z0dJa1BAU0sA7A20zK+dkXElJCQsAxMqNCDUP25dlX259J43C9QvZsPMG3vJQLO0DPM
 bUyA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTnUauMXkd1NCfMGcaGVJKSARca8iZJyffCe9r7omNruFY+Btqq/GL7DovPybIeDvFnDzwnarp2XMVjeHa@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHPqgZ+klrpeF/AYrunGlkuxYwehmd9f364wKukZlDIjYuHJM/x
 pFk++63utdgyH0w9CNpoZVZQUuZtcDZvDi6ef+ac403nZTBY0yhI7eRXj6lqYsA3Y2VpLLai/0E
 hYlD5thUe17pfMBC4tV5Hk3gEzDTHksqX6PGv6ECdq22r8+8WqIH5v0eReacm3CtNlsufofGKh7
 k/thJqTg==
X-Gm-Gg: AZFdTZd91yRF1w0gzBh31bA3QHHX578NzTpHc80LlNRJcgrCdIIEF3HjRUAAvbFMGBN
 KQsJKV6GV0IHcEZfXxZwfIX6YEz/o1hlLzjCHl+vuMfWNfT/2AIz/c67IshtDVHuC9GORWi1AVv
 EBEo5prq35fjEnE6ad/iuj24pbHDhih76Q8QXDdJ8+9isv5x22ou1hvJk9EVLE1f+pA4vuFyHno
 0c9kKO8vUfIYOYiS2d4bHtw5r4rdzhXyClRrWszhnNMRa8GJNz3WC3eVlkl+RS+bNvK5ZHBviKJ
 g63m+0iv003QgkRPdhMb79PjoQGGLZdoWQqEQJzFRQNzeSmjbeb9mA36uZE8gKOOXhvlX8pn+bn
 tIzpOHt304HHv3k4eEM0oJaHclVfigK2xz8afqVAmOgX9hIDrMOBfJkDpfVW6Yowres9DS17/LO
 0zR8GpgOouQdmakJnz4RLSgrXYvgfeBcXqG7z0GKnOV6o3maVrwe5hqTwpyROxREA6G8mpCRpCr
 0qiOHAqQ209iUG1+d6Wwg6yTuqtMnHLIKbmPdCS+7z6roiWSr+IOdhpHFnf5SJv8KLDQVH6FU97
 Xuj6Sr9L1XA7bkz4ftMiJMUqVFyqnSpHDCSrn7RzgYDE8siA5cp1bwJDhEZiUPsCzWdLmnx5dG5
 7/aW4h+H2OtczpY1fUM5zJIpaeRBizWUdFe6G7/L6Mt1+Zy1KcH4/kT+lEf+NObb+JlOj/U+66E
 dE6ZIXxSuMgERYsl1utMkFih4HGy+t3DZhSLim
X-Received: by 2002:a05:6000:4817:b0:4e2:b959:d45 with SMTP id
 ffacd0b85a97d-4e2b9590d8amr999102f8f.29.1796905165106; 
 Thu, 10 Dec 2026 04:19:25 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0295c5036sm12794129f8f.43.2026.12.10.04.19.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 04:19:24 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 12:19:23 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f
X-Gerrit-Change-Number: 1746
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1746?usp=email>
X-Gerrit-Commit: fa938a84ee6389c25b06122643f930ae512a3644
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 12:19:23 +0000
In-Reply-To: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
References: <gerrit.1782719911000.I55da68cc341bcfc707fd34ca2f84ff9b6a55501f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1NWRhNjhjYzM0MWJjZmM3MDdmZDM0Y2EyZjg0ZmY5YjZhNTU1MDFmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6f89b4296e219c5a6dfa5f247f84aeb082f4c387-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xbd7U-000000006in-0Jlx
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 probe-result ranking for server selection
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3798887354569338074=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3798887354569338074==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="eLZCkiDaOeI="; charset=UTF-8

--eLZCkiDaOeI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail )

Change subj=
ect: probe: Add probe-result ranking for server selection
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 30:

(8 comments)=


File src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
746/comment/559f2d71_66ec9904?usp=3Demail :
PS29, Line 224:     int index;
=
> `probe_result_compare` says you want determinism=2E That requires index t=
o be unique=2E [=E2=80=A6]
documented on the index field


https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/b2f25c10_3659e364?usp=3Demail :
P=
S29, Line 228: };
> Turn the comments on struct probe_result into doxygen, =
like the rest?
done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comme=
nt/52a47285_521e08e3?usp=3Demail :
PS29, Line 250:  *                      =
 and the weighted ordering is deterministically testable
> Brevity: the mot=
ivation for injecting the RNG is not needed in the interface spec, and is a=
lready ex [=E2=80=A6]
dropped=2E the commit message keeps it=2E


File src/=
openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment=
/61dac5fc_f8426e5c?usp=3Demail :
PS29, Line 176: 
> Nothing external calls =
this (neither code nor tests)=2E Make is static? [=E2=80=A6]
done=2E it is =
static now returns unsigned int, and the cast is gone


https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/1746/comment/66431409_34c19e4e?usp=3Demail :
PS29, =
Line 180:  * current (RTT-sorted) order is kept=2E */
> The code is right, =
but this isn't RFC 2782: that gives weight-0 entries a small chance to be p=
icked, [=E2=80=A6]
Agreed, weight-0 handling follows the spec, not RFC=C2=
=A02782=2E The code, the tests and the commit message now cite the "probe r=
equest and probe reply" section instead=2E


https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1746/comment/d90fc548_69ee732c?usp=3Demail :
PS29, Line 186:  =
       long sum =3D 0;
> I think you intended to make this 64-bit wide? But=
 long may be 32 bits on some platforms, most notab [=E2=80=A6]
Done, it is =
int64_t now=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/fd=
395f6e_26da6088?usp=3Demail :
PS29, Line 230:     const unsigned int margin=
 =3D (unsigned int)probe_effective_margin(&run[0], client_margin);
> The sp=
ec says "If several remotes tie for the lowest RTT and announce different m=
ax_latency_diff val [=E2=80=A6]
Good catch, thanks=2E The margin is now the=
 minimum max_latency_diff over the remotes tied for the lowest RTT=2E I add=
ed test_rank_tied_fastest_smallest_margin, which is your A/B/C example rank=
ed in both config orders=2E


File tests/unit_tests/openvpn/test_probe=2Ec:=


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/ff9f69ee_55d48338=
?usp=3Demail :
PS29, Line 798:  * the weighted selection=2E */
> This state=
s the rule backwards=2E [=E2=80=A6]
Reworded as you suggested=2E R=C4=83zva=
n found a few more stale comments and values in the same tests, which I fix=
ed too=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1746?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comm=
ent
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I55da68=
cc341bcfc707fd34ca2f84ff9b6a55501f
Gerrit-Change-Number: 1746
Gerrit-PatchS=
et: 30
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <ralf@=
mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karger <st=
effan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Comment-Date: Thu, 10 Dec 2026 12:19:23 +0000
Gerrit-HasComments=
: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Steffan Karger <steffan@ka=
rger=2Eme>

--eLZCkiDaOeI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3Demail">View Ch=
ange</a></p><p>8 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Eh:</p><ul s=
tyle=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0=
 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/1746/comment/559f2d71_66ec9904?usp=3Demail">Patch Set=
 #29, Line 224:</a> <code style=3D"font-family:monospace,monospace">    int=
 index;</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; marg=
in: 10px 0; padding: 0 10px;">`probe_result_compare` says you want determin=
ism=2E That requires index to be unique=2E [=E2=80=A6]</blockquote></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">doc=
umented on the index field</p></li><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1746/comment/b2f25c10_3659e364?usp=3Demail">Patch Set #2=
9, Line 228:</a> <code style=3D"font-family:monospace,monospace">};</code><=
/p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pad=
ding: 0 10px;">Turn the comments on struct probe_result into doxygen, like =
the rest?</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">done</p></li><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1746/comment/52a47285_521e08e3?usp=3Demail">Patch Se=
t #29, Line 250:</a> <code style=3D"font-family:monospace,monospace"> *    =
                   and the weighted ordering is deterministically testable<=
/code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px=
 0; padding: 0 10px;">Brevity: the motivation for injecting the RNG is not =
needed in the interface spec, and is already ex [=E2=80=A6]</blockquote></p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">dropped=2E the commit message keeps it=2E</p></li></ul></li><li style=3D"=
margin: 0; padding: 0;"><p>File src/openvpn/probe=2Ec:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1746/comment/61dac5fc_f8426e5c?usp=3Demail">Patch Set #29, Line 1=
76:</a> <code style=3D"font-family:monospace,monospace"></code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">Nothing external calls this (neither code nor tests)=2E Make is static?=
 [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">done=2E it is static now returns unsigned int=
, and the cast is gone</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;=
"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1746/comment/66431409_34c19e4e?usp=3Demail">Patch Set #29, Li=
ne 180:</a> <code style=3D"font-family:monospace,monospace"> * current (RTT=
-sorted) order is kept=2E */</code></p><p><blockquote style=3D"border-left:=
 1px solid #aaa; margin: 10px 0; padding: 0 10px;">The code is right, but t=
his isn&#39;t RFC 2782: that gives weight-0 entries a small chance to be pi=
cked, [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Agreed, weight-0 handling follows the sp=
ec, not RFC=C2=A02782=2E The code, the tests and the commit message now cit=
e the &quot;probe request and probe reply&quot; section instead=2E</p></li>=
<li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4p=
x;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/d90f=
c548_69ee732c?usp=3Demail">Patch Set #29, Line 186:</a> <code style=3D"font=
-family:monospace,monospace">        long sum =3D 0;</code></p><p><blockquo=
te style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">=
I think you intended to make this 64-bit wide? But long may be 32 bits on s=
ome platforms, most notab [=E2=80=A6]</blockquote></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Done, it is int64_t =
now=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"ma=
rgin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
46/comment/fd395f6e_26da6088?usp=3Demail">Patch Set #29, Line 230:</a> <cod=
e style=3D"font-family:monospace,monospace">    const unsigned int margin =
=3D (unsigned int)probe_effective_margin(&amp;run[0], client_margin);</code=
></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; p=
adding: 0 10px;">The spec says &quot;If several remotes tie for the lowest =
RTT and announce different max_latency_diff val [=E2=80=A6]</blockquote></p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">Good catch, thanks=2E The margin is now the minimum max_latency_diff over=
 the remotes tied for the lowest RTT=2E I added test_rank_tied_fastest_smal=
lest_margin, which is your A/B/C example ranked in both config orders=2E</p=
></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File tests/unit_tes=
ts/openvpn/test_probe=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px=
;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746/comment/ff9f6=
9ee_55d48338?usp=3Demail">Patch Set #29, Line 798:</a> <code style=3D"font-=
family:monospace,monospace"> * the weighted selection=2E */</code></p><p><b=
lockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 =
10px;">This states the rule backwards=2E [=E2=80=A6]</blockquote></p><p cla=
ss=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Rewor=
ded as you suggested=2E R=C4=83zvan found a few more stale comments and val=
ues in the same tests, which I fixed too=2E</p></li></ul></li></ul><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1746?usp=3D=
email">change 1746</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1746?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I55da68cc341bcfc707fd34ca2f84ff9b6a55501f </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 1746 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 30 </div>
<div style=3D"display:none"> Gerrit-Owner=
: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelb=
it=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan K=
arger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Ka=
rger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 12:19:23 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div styl=
e=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none=
"> Comment-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

=
</body></html>
--eLZCkiDaOeI=--


--===============3798887354569338074==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3798887354569338074==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3798887354569338074==--

