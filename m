Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0779606A339
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ky0gxtaV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=I9NXFam0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=K8C/J0Pp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bwmaiYMR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RLSaQ4bhoj/wGRXeqW/AZlY0kNf+a1sYgaSzakO1N+o=; b=Ky0gxtaVr1eV8MulDdyJkeFGh/
	mymBM2IEM6MW2IOtMrVlALFXUlGzIZp32RIqMD0MmIf7oubfh1ndYZEpWFM3hn8gKyHBxDTMGbscm
	hnqxi7l7eOZJPiDIfd4iTEWq5X2VLB7BAtWub5fSDPIyBzqgxAfiRLJVuf1wY6/CHLlI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfdnS-000000005eY-2pWn;
	Mon, 21 Dec 2026 13:51:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfdnR-000000005eQ-1l7j
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=En/woP5ZA6w/7MjrtKHjHeeTXep8zLf/aLWEwly1z5Y=; b=I9NXFam0wqBmstF/eljMMGk5X6
 6jHQ+MtJhiD5DprLwpvLx56gRiZ8JBZUYcekxB36eavi33JGVfEYZrh4evTqFbsfuxk4/mW68G9wy
 RGZIrQxLZIsI5+GnGk/8zMVm+QFoSN1W/EmCE1DWLxBLNpJgc/fDkhYYuUkji+q5BARE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=En/woP5ZA6w/7MjrtKHjHeeTXep8zLf/aLWEwly1z5Y=; b=K8C/J0PpXS57NLRFh8TdElqjhM
 /y+9id5meQmis0j0py9TqlmDSy06teMTS6kYMtITb2Rlt7fTjwPNafHrrUoM+Bl14IlAnFgxmRjpi
 d3aaR3wZxwbw6UgKim0I6x3y4TRau5Hf2+8E9jMnbSVcTCBQH4OX/6D4E+jcKq/2l4Po=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfdnP-000000003n9-3Px6 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:51:25 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so1971546f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 05:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797861077; x=1798465877; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=En/woP5ZA6w/7MjrtKHjHeeTXep8zLf/aLWEwly1z5Y=;
 b=bwmaiYMR/UK0td41xVKDnB4YxtRKN9ue6mPxYzrcsnONTBXEA+IEajt3SZ+7004Iqe
 yqZC3XR1npHc7B6VfTnYJN93HZxqAlxc5vbvLi57/WUSX1qZsQRelTd9+4n3gZU70uQt
 Tmze6cSIM4GLHb+ZIoOpssRpmqBA3u2gnfw/jqvrX+zJvH+AY1/xKAr71poLAW5GliLb
 NdJL5qI7PpgWlEgEuSrztGywd1seLDIZcTvqoS79wimlLm4Q+dkWyUOsRPoGtB0s7zFa
 5jUF2VyYB/rN5oxq3zefISROlhUh8PDhIMUVJ/3CNjH3IaE9XE+CNKh+39LUeCliNsDc
 fxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861077; x=1798465877;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=En/woP5ZA6w/7MjrtKHjHeeTXep8zLf/aLWEwly1z5Y=;
 b=SJMV19LZ2/7dhIF3kG88AIVb5aQQKYwktG5ImXtcfoEsGbRaRqdv23l0UwBDizNj0O
 /ershHdlIt/hZ+e7DkoM9L+LGlZ2b9EiOI7FUV1haW2YC47+YbU3WLne1BtYTx6ru8mM
 dGuPUuo7cNmERxRZhbl5E7Z6aJNRbHaGMkVoezWBQCqDz5ddpvVGzMgDWUXtpmxScmnX
 cnGxW3WZdwSOP+8A18g7AOCUQPDYr3bfE9HquIrAE1fMpYC/TrHkracptIB9rsiJt0RN
 EbdpzKivRGUeVWCw+f25Bg8CG6idNbyi3rhcoKqlNvKCEF2rmGwNl6+GLjgRzzSkG+jJ
 bbvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzqoczhwoxV65HBQ5EDiRHMgWv+udWS4YN+zI9STECKV01+SqMj9plIKtHLeesCz+ZMOlk3hiQv0v9MFfO@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHnipkWyubrZGlI8swZC5NDFN9oVimACZdk89U3AO31a9uIaAqd
 lof0Vl0qOLfkUXWkMmvd/JGCjATO/ZOSGA23wU7wGJuxthLsZhWUtqK17KhGWCsEOwgCJmfUGFi
 c/tIbpPPIs2X8b00RiQ7ceHy9CVl4oTJXWLS0LpL2WMZ8U33vgoFxamSlXbqmet63EiCZ
X-Gm-Gg: AZFdTZcZ8hEwRepaI5+j3SVLVTX9u5vB76gJOS7/aQg4fXpiT8SQymSgy6w7Q4mdgt9
 jP+zWz2DVheKJFZVdlHhMX8oRypJZj8/QHx/TRJWRC3WMXMw7i1QILgfFgbDXLNYfnD3uVsYbGR
 srEg4LQ72J99XxvhM5bg7OWFi4J/s/+iUR7SsA7mwWU/oNg0hSA8w458JbrqxnFHQwRbsMOz8j6
 23M9aJ8QodJQs+99/xrX2XpudduQJyBneEDY2BMcOkt/6V1ULn7IuT9GGk/33E2E+5kMOk5kkbh
 EDrPkdFj8cenOx1hGhaLYfxGDtyfGeYSwBh4OVdhkTeevB7jNPiMWUADda+XjhjxQJtsUexYaMG
 QVz54ElTANcSnPhHU2MYbK4S2YR/+lXMaMetqvck4mhyGyFT3xAtX3iWyTs1Q5BnK85An4uMqgq
 aDQsAzgACsurqk68RzPgFJ8gxcghBsmJKjwlIJpAPVzROAL0V2mIC/HrY2wpwPUqywsiNaJFsMA
 Cj6iipf4agVhne0sG2G3zlgTV84CzkYq82tOE3FvuHuqbuiUQl/XsZ01VMTFVCPuhkKPao65gf2
 Mn4yNHeEH5QwOWDU8WS1BxuA7/DVFbspm3kxD1QM0wR071Tqf92S96jGmzkG891VapYjeoiMhdj
 M/TkGXp0Q9BG2x1JhpJiBykCifT210od0JC/z2MILqxPBvX9fO8W5h55aIjxux9h5jo06FiCcRb
 u+DcAxJemSNCuGxviUSUDqhbNqaEOAvDoM6ZWX7w==
X-Received: by 2002:a05:6000:2999:10b0:4ef:575d:e0de with SMTP id
 ffacd0b85a97d-4ef575de257mr7595935f8f.9.1797861076888; 
 Mon, 21 Dec 2026 05:51:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm17222170f8f.20.2026.12.21.05.51.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 05:51:16 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 13:51:15 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
X-Gerrit-Change-Number: 2423
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2423?usp=email>
X-Gerrit-Commit: a55399721dc603ad050f3ca9434038dcf1991996
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 13:51:15 +0000
In-Reply-To: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
References: <gerrit.1797004363000.Ief49103daf279f81812be7cbb9ef1f88db8457d2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkllZjQ5MTAzZGFmMjc5ZjgxODEyYmU3Y2JiOWVmMWY4OGRiODQ1N2QyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d75f16cabd646a75a9ee8624547b9de06a0bbd6d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfdnP-000000003n9-3Px6
Subject: [Openvpn-devel] [M] Change in openvpn[master]: plugin: Document
 actual syntax for --plugin and cleanup related code
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2330168759310907480=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2330168759310907480==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rr7yTLY6r5c="; charset=UTF-8

--rr7yTLY6r5c=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail )

Change=
 subject: plugin: Document actual syntax for --plugin and cleanup related c=
ode
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 4:

(3 comments)

File src/openvpn/misc=2Eh:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2423/comment/84f4e2dd_c8c25608?usp=3Demail :
PS3, Line 4=
9:     @return array allocated in @p gc
> Nit: I don't know if we care, but=
 the other comments in the file use a single `*` on each line past  [=E2=80=
=A6]
So annoying that clang-format doesn't support fixing that up automatic=
ally=2E=2E=2E


File src/openvpn/misc=2Ec:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2423/comment/b89c7352_f6819f9d?usp=3Demail :
PS3, Line 573:    =
 if (first)
> `make_arg_array()` is only called with `argc =3D=3D 2` now, s=
o `first` and `parms` are never `NULL`=2E
Done


https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2423/comment/34316c94_53fc6ae2?usp=3Demail :
PS3, Line 6=
94:         const int c =3D *line;
> This now breaks the `isalnum()`/`ispri=
nt()` calls=2E [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2423?usp=3Demail
To unsubscribe, or for help writing =
mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ge=
rrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Ger=
rit-Change-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2
Gerrit-Change-Numb=
er: 2423
Gerrit-PatchSet: 4
Gerrit-Owner: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 21 Dec 2026 13:51:15 +0000
=
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>

--rr7yTLY6r5c=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">Vi=
ew Change</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/misc=2Eh:</p><=
ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding:=
 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2423/comment/84f4e2dd_c8c25608?usp=3Demail">Patch=
 Set #3, Line 49:</a> <code style=3D"font-family:monospace,monospace">    @=
return array allocated in @p gc</code></p><p><blockquote style=3D"border-le=
ft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Nit: I don&#39;t know=
 if we care, but the other comments in the file use a single `*` on each li=
ne past  [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-spa=
ce: pre-wrap; word-wrap: break-word;">So annoying that clang-format doesn&#=
39;t support fixing that up automatically=2E=2E=2E</p></li></ul></li><li st=
yle=3D"margin: 0; padding: 0;"><p>File src/openvpn/misc=2Ec:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 1=
6px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2423/comment/b89c7352_f6819f9d?usp=3Demail">Patch Set #3=
, Line 573:</a> <code style=3D"font-family:monospace,monospace">    if (fir=
st)</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: =
10px 0; padding: 0 10px;">`make_arg_array()` is only called with `argc =3D=
=3D 2` now, so `first` and `parms` are never `NULL`=2E</blockquote></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Don=
e</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423/co=
mment/34316c94_53fc6ae2?usp=3Demail">Patch Set #3, Line 694:</a> <code styl=
e=3D"font-family:monospace,monospace">        const int c =3D *line;</code>=
</p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pa=
dding: 0 10px;">This now breaks the `isalnum()`/`isprint()` calls=2E [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=3Demail">change =
2423</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2423?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ief49103daf279f81812be7cbb9ef1f88db8457d2 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2423 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Mon, 21 Dec 2026 13:51:15 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Ge=
rrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To=
: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--rr7yTLY6r5c=--


--===============2330168759310907480==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2330168759310907480==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2330168759310907480==--

