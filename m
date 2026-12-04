Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E565606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PA4al8ZI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MmXEtgkJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mmoAh2nE;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QihqDGJ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8WdGnwIOXyKJkhQWLaK1itikzCnvrpwLUlCsJaEjSJQ=; b=PA4al8ZIM/KliEK3Q+7VuvAioG
	fYO6koTvWWp4HSdU8r7RLbPMeOGMrGzhfsqX2znlqUqT4nvvc2W6I7sXLVIqKeBORybPYEyELc5v7
	Z2Nvxf5ZxSBxtsE/ufroSqG4QxdTEH1NRbuhcT5nBCC3+LXRqUYnihaWBE+1maU22nZE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUNR-000000001WF-48Br;
	Fri, 04 Dec 2026 14:35:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZUNR-000000001W9-24S0
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:35:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9vdewZ2bljytFF0h36MWr49oF4mThxZJf1uZHQyFgOE=; b=MmXEtgkJB/6bQcXWc2+meYKKWc
 4/A9VvEFC9ELcv8iF55kkzOTRXx6BtNb+ZrbJPA5hoW368b2QX/2cS2LJ85lm1887LfLH2sLk6g1o
 6IQrPgxd+06zPKubuACIEJ+o/4wyxEDwjxlGuPy1yYATxdN8fpTl8jeGDaOe79bppSiw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9vdewZ2bljytFF0h36MWr49oF4mThxZJf1uZHQyFgOE=; b=mmoAh2nEzDNQl4FkaKZJuhmNpu
 OrThA3TQVO8JON0MSBwxQfDnwG6sTaTeKwd4KPhidBTttrmGV08Q796A2p7CmiuH61QHdmP3tfN2D
 zYZ+aFi3IqUa4KuYWa+ZSHM3/chbjLd3HaT6Ot8LY9nxe00SqEmXAs+JeRhUBPiwpxz4=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZUNO-000000002kP-2jHf for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:35:09 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so671378f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796394900; x=1796999700; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9vdewZ2bljytFF0h36MWr49oF4mThxZJf1uZHQyFgOE=;
 b=QihqDGJ3oyNaMHcYCraUJ7pTTUtyWNDlWp4RNgRHFMjuVHEYvce0f6GFg9eMl+yRE3
 e694WsxqIaNKxoW4zdecH1zxdD8SbDKFHcFbmly12wn1+DDS2sFGRQ05gCiVMzMjgxtf
 ATo9a21MbQaPxA7BTo2vNjWcxAkKNVuPXcLc5ZQ0ODlfDbn6TljEFC1WzMYCV4P3Ko02
 q6NkLKyclqfWTO9UlIjpvPYsGwPOvwwydUdDosprl0VMOXtDp7TbmMf1Ko4w8rbkNYpx
 SV4r6Q2Bi+HbsJ+DUJzNwOZX6np1jn9+Y7Nn3LwnMhjkHi2nTUrcg/ttPqUWCnN1lQ9v
 BYcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394900; x=1796999700;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9vdewZ2bljytFF0h36MWr49oF4mThxZJf1uZHQyFgOE=;
 b=UOZfogOsAs+Xjt7psTXJEhC70Nca1+8LbgZ2ki89vkfT4kK6xQhiUka5/8MqedXOH2
 /Vby70ZC+LEEKjobbgz7dPqJYyr2ruQJSKOmHu3iaE9U6d6IKCvvShOVEqijdHHM+6n1
 oF5gAiTTOtJXI5VPcXXf0SvrrJbC2OWZ3ZsK/rOE3uP4NjlXqBTdVBlMfpmNLsW01S1e
 kO2mC0Ybc/u4A2Fz5iCotS7Wj7UbaDQauAQqSc7u/5FsdyImepk0x4LsEkiIUav4i0sL
 UUUY2fDzvRkdJSof6YRx/k4AzYMgslFkL9DgADmjqaFPK94JP/u0MfvA/ytOyjRn1TrO
 b10g==
X-Forwarded-Encrypted: i=1;
 AL+hErFrUBhz0LGjyxOieMOEXR3qIDhl9mdCSlUFPO7KRvyPVALpqEPH+ODmViF715CvpmMkZ8XxrboGZigxnzpN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHGVgPa2UXf3XTxsUUC1aLFqaVoFZwc3+OtsUossvMfyRiXWiNC
 ubYcc+piodXpOJw6QbcwKigjREM6936YQ/nucSUulnZ2pXEJiLKdhxGiUyf5z9IO8hV8aCDlwsI
 LoCVFqXhSf1/k17uAIvvWKRCIzaXnP2Yatz4YN2kAcDYshhfV6WmvOKYkf9q/stlEPvMw
X-Gm-Gg: AZFdTZfv/eir5BuijiDU5k0X0jxuxeYTxYWC/tcOUaOlbNiEAGCH47qNkBBSCNoryvu
 1oerWGOst2B0HTujE4/6B4k1XAgndlDYG46EgCq36cGhRTKFvAmn9GXWEtxIFim5JeZMma5bCnf
 DBjQ7xyRHubk7OPEIQ2QZgKkvXcEpc/niQKUUrSLe/U76h7nNcte1xRPr+spax00ykM4ve3vgeV
 bepwJJHt3WoA40NYBayVAOfSzxH6qhY4xJRcMQfunOli2MYqrTxEa+qvEdYLddJnZ/oSO4qVzNZ
 +Mvia83BVtv11BSbB0V2atEEfmOfUyd2A+h1uxfhSbludPxc5yk1eqRsbjMOKHzSwksJK2vsHx2
 xWJGBi73b764/qTH498dWsQKs4cHcRw+/uyvC36RMpVZZdfcZSKwRkruhWvnjpsXT9Jbuq8bVaZ
 h4m/zygyQclQ5IB8jgngXUWC4VTFO6/MlcwHDXG5rX2pyu7+Sl2dQpMOiJBcayB42lfgSgIyF7+
 yMK3yzd7mvZrcBF+TC5wdfE/B21EIHkdASjBsFPGOLRY0B0bFu0ZoPZZQH7fABpysVICPCw/Pha
 dD5/rYusphzoJiy7jp+PCc1g2ieUwXsIsgw1DIYl2sofvAd/lB60lVp/cCMwlLs5M00ZAHOw26T
 cWY+7R66fKkB452ZwhnwPE+RnvYEwKuoM0L4MZ8PGBNhHL0bRn30FRhW8RcOJQFaiqqNxG5Rsjx
 4Ow2l3GnYuCpiRMDSMkSYp2dHrMqlGjKmkdPQF
X-Received: by 2002:a05:6000:98d:b0:4d0:97a8:e1b1 with SMTP id
 ffacd0b85a97d-4d1eb4f8be2mr3776721f8f.57.1796394899809; 
 Fri, 04 Dec 2026 06:34:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm5603118f8f.7.2026.12.04.06.34.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:34:59 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:34:57 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 32
X-Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
X-Gerrit-Change-Number: 1744
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1744?usp=email>
X-Gerrit-Commit: a2e9ea4e631cd8de552551b540dcef2d6a756d37
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 14:34:57 +0000
In-Reply-To: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
References: <gerrit.1782719911000.I930d3789e0313aa0c3bc51ee5fd1d108343d59f0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk5MzBkMzc4OWUwMzEzYWEwYzNiYzUxZWU1ZmQxZDEwODM0M2Q1OWYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2c9b7e561d191dfc7f3aaba32b9cb8faf69ae26a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZUNO-000000002kP-2jHf
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Answer probe
 requests on the server (P_CONTROL_V2)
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
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7654565650227898931=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7654565650227898931==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="CbTMPtLs7LQ="; charset=UTF-8

--CbTMPtLs7LQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Ralf=
 Lici, R=C4=83zvan Cojocaru, Steffan Karger=2E

Lev Stipakov has posted com=
ments on this change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1744?usp=3Demail )

Change subject: probe: Answer probe requests =
on the server (P_CONTROL_V2)
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E


Patch Set 32:

(7 comments)

Commit Message:

https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/cf4dcf9d_834fb218?usp=3Demail =
:
PS31, Line 36: the handshake would no longer take=2E
> But isn't the cook=
ie tied to the server clock? While the replay window here is about client c=
lock dr [=E2=80=A6]
Yeah, cookie is built from the server clock time, so it=
s freshness doesn't depend on the request age=2E The window is now PROBE_TI=
MESTAMP_WINDOW, 60s=2E


File src/openvpn/mudp=2Ec:

https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1744/comment/ffbdbdb0_cd502a2b?usp=3Demail :
PS31, Lin=
e 104:     struct buffer payload =3D alloc_buf_gc(128, &gc);
> Why 128? Can=
't we use some constant value that is enough?
Now CTRL_MSG_TLV_HEADER_LEN +=
 PROBE_REPLY_LEN, which is exactly enough=2E


https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1744/comment/8499e8b3_4eed8e2a?usp=3Demail :
PS31, Line 282:=
          * know a reply is going out, so probes are capped like resets */
=
> I had to read these comments about the rate limiter checks multiple times=
 before I could parse what  [=E2=80=A6]
Yes, you got it right=2E Took your =
wording=2E


File src/openvpn/multi=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1744/comment/6b0b0405_b68c1726?usp=3Demail :
PS31, Line 404: a tw=
entieth
              :      * of the initial packet rate and at least one =
per period
> This bit is really just restating the code in comments=2E
Cut =
to single line=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment=
/5ff96e44_93759783?usp=3Demail :
PS31, Line 410:      * saying so in the lo=
g on every period would be the flood doing it=2E */
> Not sure what this is=
 trying to say=2E "Don't flood the logs"? [=E2=80=A6]
Removed=2E


File src=
/openvpn/ssl_pkt=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comm=
ent/e3dd221c_217d2023?usp=3Demail :
PS31, Line 138:      * the caller to wo=
rk out from its TLVs=2E */
> Overly verbose=2E [=E2=80=A6]
Dropped both, le=
ft only TLV sentence=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/c=
omment/0f9023a9_1fdc503f?usp=3Demail :
PS31, Line 267:  * not have=2E It is=
 to a probe reply what tls_reset_standalone() is to a reset=2E
> This too i=
s about the generic P_CONTROL_V2 layer, so I don't think it should be prese=
nted as a probe [=E2=80=A6]
Reworded as a P_CONTROL_V2 function, with the p=
robe reply named only as its first caller=2E



-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branc=
h: master
Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0
Gerri=
t-Change-Number: 1744
Gerrit-PatchSet: 32
Gerrit-Owner: Lev Stipakov <lstip=
akov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffa=
n Karger <steffan@karger=2Eme>
Gerrit-CC: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-Attention: Steffan Karger <steffan@karger=2Em=
e>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Atten=
tion: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Fri,=
 04 Dec 2026 14:34:57 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
C=
omment-In-Reply-To: Steffan Karger <steffan@karger=2Eme>

--CbTMPtLs7LQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Ralf Lici, R=C4=83zv=
an Cojocaru, Steffan Karger=2E </p>
<p>Lev Stipakov has posted comments on =
this change by Lev Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1744?usp=3Demail">View Change</a></p><p>7 comments:</p><ul =
style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;=
"><p>Commit Message:</p><ul style=3D"list-style: none; padding: 0;"><li sty=
le=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/cf4dcf9d_83=
4fb218?usp=3Demail">Patch Set #31, Line 36:</a> <code style=3D"font-family:=
monospace,monospace">the handshake would no longer take=2E</code></p><p><bl=
ockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 1=
0px;">But isn&#39;t the cookie tied to the server clock? While the replay w=
indow here is about client clock dr [=E2=80=A6]</blockquote></p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Yeah, cook=
ie is built from the server clock time, so its freshness doesn&#39;t depend=
 on the request age=2E The window is now PROBE_TIMESTAMP_WINDOW, 60s=2E</p>=
</li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mud=
p=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/ffbdbdb0_cd502a2b?usp=3De=
mail">Patch Set #31, Line 104:</a> <code style=3D"font-family:monospace,mon=
ospace">    struct buffer payload =3D alloc_buf_gc(128, &amp;gc);</code></p=
><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; paddi=
ng: 0 10px;">Why 128? Can&#39;t we use some constant value that is enough?<=
/blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wr=
ap: break-word;">Now CTRL_MSG_TLV_HEADER_LEN + PROBE_REPLY_LEN, which is ex=
actly enough=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1744/comment/8499e8b3_4eed8e2a?usp=3Demail">Patch Set #31, Line 282:=
</a> <code style=3D"font-family:monospace,monospace">         * know a repl=
y is going out, so probes are capped like resets */</code></p><p><blockquot=
e style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I=
 had to read these comments about the rate limiter checks multiple times be=
fore I could parse what  [=E2=80=A6]</blockquote></p><p class=3D"blocks" st=
yle=3D"white-space: pre-wrap; word-wrap: break-word;">Yes, you got it right=
=2E Took your wording=2E</p></li></ul></li><li style=3D"margin: 0; padding:=
 0;"><p>File src/openvpn/multi=2Ec:</p><ul style=3D"list-style: none; paddi=
ng: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bo=
ttom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comm=
ent/6b0b0405_b68c1726?usp=3Demail">Patch Set #31, Line 404:</a> </p><p><blo=
ckquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10=
px;"><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;">a twentieth<br>     * of the initial packet rate and at =
least one per period<br></pre></blockquote></p><p><blockquote style=3D"bord=
er-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This bit is real=
ly just restating the code in comments=2E</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Cut to single li=
ne=2E</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"mar=
gin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
4/comment/5ff96e44_93759783?usp=3Demail">Patch Set #31, Line 410:</a> <code=
 style=3D"font-family:monospace,monospace">     * saying so in the log on e=
very period would be the flood doing it=2E */</code></p><p><blockquote styl=
e=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Not sur=
e what this is trying to say=2E &quot;Don&#39;t flood the logs&quot;? [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Removed=2E</p></li></ul></li><li style=3D"margin: =
0; padding: 0;"><p>File src/openvpn/ssl_pkt=2Eh:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1744/comment/e3dd221c_217d2023?usp=3Demail">Patch Set #31, Line 138:</a=
> <code style=3D"font-family:monospace,monospace">     * the caller to work=
 out from its TLVs=2E */</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">Overly verbose=2E [=E2=80=A6=
]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">Dropped both, left only TLV sentence=2E</p></li><li styl=
e=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1744/comment/0f9023a9_1fd=
c503f?usp=3Demail">Patch Set #31, Line 267:</a> <code style=3D"font-family:=
monospace,monospace"> * not have=2E It is to a probe reply what tls_reset_s=
tandalone() is to a reset=2E</code></p><p><blockquote style=3D"border-left:=
 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This too is about the ge=
neric P_CONTROL_V2 layer, so I don&#39;t think it should be presented as a =
probe [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space:=
 pre-wrap; word-wrap: break-word;">Reworded as a P_CONTROL_V2 function, wit=
h the probe reply named only as its first caller=2E</p></li></ul></li></ul>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/174=
4?usp=3Demail">change 1744</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1744?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I930d3789e0313aa0c3bc51ee5fd1d108343d59f0 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 1744 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 32 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@=
mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: St=
effan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ste=
ffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@l=
ichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Dat=
e: Fri, 04 Dec 2026 14:34:57 +0000 </div>
<div style=3D"display:none"> Gerr=
it-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: =
No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Steffan Karger =
&lt;steffan@karger=2Eme&gt; </div>

</body></html>
--CbTMPtLs7LQ=--


--===============7654565650227898931==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7654565650227898931==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7654565650227898931==--

