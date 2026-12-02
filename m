Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E713B606A323
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=f9DkdzZu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d6AMsnWx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kD6gq9U+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UptwAnQD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pN4dWWo9jO0QibP+K8bJMf3FY71g4fHTAaL7eOoM5wg=; b=f9DkdzZuhnrJd1D9tAuG0AhPjw
	Z9r7khSbY3WwFL3ZMYMlTGcPVS4zkGeP3RdjLyb+u2DpOgv9oxHLyUGpZsUtuU45Eyvpzu4xgQY/q
	pddYopD6dVKAHGGxN/EdUx5T7ck7e2ElSlWfyCIsk0fgujmr2EVGkGHkcgaKR1qjFuqk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYm6E-000000002CN-1GBT;
	Wed, 02 Dec 2026 15:18:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYm6C-000000002CF-34Xp
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:18:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V6MXozHpANaQTF0CmxLXTFQ5Fu5evNZxvnOl60gX1S4=; b=d6AMsnWxKhRHOyM4mfezAo31HS
 ba8ZpVPKWjdiAOFAbR4p97PMYa2s/akFfOA/RkFGEZ0TZCAvgzmYZDbEGzoq+8XtALEzf8GURfDnh
 l/HoVoZIusD4oIATyw9vSmk2zN2txXN8gNXGGyE2b8kzYTaVg6yy/HnIajXOLLPdkPa0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V6MXozHpANaQTF0CmxLXTFQ5Fu5evNZxvnOl60gX1S4=; b=kD6gq9U+Rf9MyFCie2Bg6rnIiU
 VN7n2b3F29HRonW6HNxiEeo2L0uxBYs0Z8lEf72ZqRSM4n3TEaXGN7JCyQi6/fBYQbmArMdqGyDgw
 7guaHr86mtZoke89g0dDOoE8ZyoymOddzpf8807Le/88Ypff5KxCWzngDKMgkLaR9Qxg=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYm69-000000002TN-2D1M for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:18:24 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so21742725e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 07:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796224695; x=1796829495; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=V6MXozHpANaQTF0CmxLXTFQ5Fu5evNZxvnOl60gX1S4=;
 b=UptwAnQDbwFsvhdTwidRJyc6ZMCgEBWGMC33427+NI5NLHm5wt6G79WFfY38n9wqq0
 iWEnFHqaTwQwqLKVLQUUOa8m6isR8/4V4JDLqulkYKmGeaYTXwV0S4KIEjPpFyJr6fDV
 uU0zcmGQFg2N84RTdky/+Qc+pZoloSfjoHgH0aKPE3i0z3AVAYdSzY0KEk3QJ0uvTlqV
 a64Lf3Pe9I+XH2RBdH7OF6ZgJn6XhKYP2delmr7KXyY4Z4UjI3PWnFw4U+eRskrs759j
 kYoST+HdfqoOgJZZayFUN+77M5Ise9siNUJoffkkyurPjvzo/gZKUfASkdYCT9wJ3Xw9
 958Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796224695; x=1796829495;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=V6MXozHpANaQTF0CmxLXTFQ5Fu5evNZxvnOl60gX1S4=;
 b=Vmq9xElPnlvYRQUqp7Pe9CM98Uqms1URqBGnFvBfD9PNBDcFr8prykrQqZvynVBIym
 i/ODlRrdtzmhKdxITcM/5hQdsCu341GxOTIsc1x2Jx/bMhvrG7DH78hCe4PGsyzR8jEM
 pHvhWcRiv+KRxRlKW5lOtw9YURiPU1FjxHULfXObAvOj/Ucrw7q3MN6aYmUbkU51Mqhx
 oAyMm5j0zCxyVtNA2oKS3e7MniOtl+ldEF+zGg1IFJOufX76oRbHlvgedrdFvI3iEs/L
 ck/cvmiyx2CFcmi+BRzK+TVKOxbGjIJTgphVl1/7ZQoEXwOvRAppxTOJk40I0WALrb+H
 9W+A==
X-Forwarded-Encrypted: i=1;
 AL+hErGEAPF/tLKqPRLv1cznr7U2W0++a9W0XU5cHvvZay0PeRlW9Y/QYPpE38gyPVvUzAA6BhgqziX10wzYqzU5@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/YpXEDG27nAuc9LZRXsUIQJ0iwL4WcazKGfzDoh/KjykFQerPj
 F0Ix1WSW3UMvnTw1+AolrsFCgY/e4ZRl+akuvA6BZqYcUQcE8kUm1LKo7cdyE7DzWYM6Q1k8y3u
 AO55jNL9dxic6EnftChJa2Dgp55NbkMeJpPNlBjQOfIH9jARwHJ2t2LpjQLyNvrZ9menE
X-Gm-Gg: AZFdTZcuM5t8tB97jeSV7MBny4TCJiWKyb5j4F+jLFwgr0EedNHIMcD9KTh0vI8D1Uc
 u8vxe4pm3uK5W0aaPj8NwILMrIEu0Bl3oUH53m7N0grTvMx3w8SWTmZ6u0ibY7a7D5fhGsczlls
 kc3vFDpxFgH9YVmJ/5JRlw6+Kr3BAtuzZP6JGeuilqj9ea9XDlh7B6rP9di4qLqMOHZGEwln2yr
 HSaD3K4hHKVXVGW+sX5qaGPdL+mw2SKut+6KqFSUzWXo16XPB6VsVdz0LIpLoQ9N6xe2PVWu3LO
 tfAr5gVRQ3W+5HVFLy/QPTGzJ/xStBGB1a2RvRj85DKdHsyMtoWa3sXXl25FhEXMS4JmKj3BYoV
 2Y1TbICrjw3dZhP/hEpgaiN0MRlNNBB++9F8UcaK+dnS7sWVRdH+k12nTIp8gKv/rSuX2cnhsA+
 IfoCQBKJbLF+f5S+LxwBbZmIX+S/A8AuBPvB7Xat3ATAcfVcNBu8HifNLA+amBJ/4gxdGcTZ0BD
 BU0lyVxGp/Nkvu8DNFVq2AnTqfZzz3BHHz3+qxWHz3XJ9nPC7NxAlav4fCcL8mkiiQcDcdo1GGB
 tXem4/pmTSPL/KDtMUwHXGHJZGYvCfYkZndMkFve0P7DPcOJLeLEWZIQij258pfU2xuVdbG/OeO
 829O9wfRG9pFZW58DPuJwtl9lBuKcVRM8l72l9tnpJcGBH+XDB713SzNQjE54txqM/2R05D8ioU
 oZXynsxdqdwTqjdw==
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id
 5b1f17b1804b1-4bb887fb678mr744523475e9.4.1796224694634; 
 Wed, 02 Dec 2026 07:18:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1492060755e9.11.2026.12.02.07.18.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:18:14 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 15:18:13 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 28
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 3023cab8d4925deb56179c1f23ec1c8361cfcae4
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 15:18:13 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <bcaa59a22fd6bd01ad24979b4327e2f513261226-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYm69-000000002TN-2D1M
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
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
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1591814318238743581=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1591814318238743581==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="oYL2bolmRlg="; charset=UTF-8

--oYL2bolmRlg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Lev Stipakov=2E

S=
teffan Karger has posted comments on this change by Lev Stipakov=2E ( https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail )

Change subject: p=
robe: Add probe request lookup and the probe-reply decision
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 28: Code-Review-1=


(5 comments)

Patchset:

PS28: 
Sorry for not having time to check these =
before=2E But I do have a few questions about this one, of which only one i=
s more than a nit: the API choice=2E

I can also imagine we'll move forward=
 anyway now, but wanted to at least pose the questions so you can consider=
=2E


Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comm=
ent/438be757_debd9654?usp=3Demail :
PS28, Line 26: the window is the caller=
's too; the server path passes --hand-window=2E
It's only the next patch th=
at actually does something with --hand-window, right?

(As a side note, it =
would probably have been batter to combine this commit and the next=2E I ke=
ep going back-and-forth to check how the follow-up commit uses these new AP=
Is=2E)


File src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1742/comment/49dad2b1_9536ecfd?usp=3Demail :
PS28, Line 147:  * consu=
med as it is read=2E
Consuming the payload works for now, but once we add m=
ore TLVs that could come back and bite us=2E Don't you want to iterate over=
 the TLVs and do switch-case like handling instead?


File src/openvpn/prob=
e=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/2033d82a_ec=
2749b7?usp=3Demail :
PS28, Line 97: probe_request_find(struct buffer *paylo=
ad, struct probe_request *req)
This is only used in probe_request_check, sh=
ould it be static? Or just integrated into _check?


https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/1742/comment/05ba913a_69ef80ab?usp=3Demail :
PS28, Lin=
e 102: }
This also accepts probe requests with the optional bit set, while =
the rfc says it must be 0=2E Was that deliberate? I think it doesn't hurt, =
but maybe good to document=2E



-- 
To view, visit https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1742?usp=3Demail
To unsubscribe, or for help writing ma=
il filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerr=
it-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Number=
: 1742
Gerrit-PatchSet: 28
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Eco=
m>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Review=
er: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici =
<ralf@mandelbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: L=
ev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Wed, 02 Dec 2026 15:18:13 +0000=

Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--oYL2bolmRlg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Lev Stipakov=2E </p>
<p>Steffan Ka=
rger has posted comments on this change by Lev Stipakov=2E</p><p>Patch set =
28:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px;=
 padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail">View Cha=
nge</a></p><p>5 comments:</p><ul style=3D"list-style: none; padding: 0;"><l=
i style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style:=
 none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1742?tab=3Dcomments&amp;usp=3Demail">Patch Set #28:</a> </p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Sorry for =
not having time to check these before=2E But I do have a few questions abou=
t this one, of which only one is more than a nit: the API choice=2E</p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I c=
an also imagine we&#39;ll move forward anyway now, but wanted to at least p=
ose the questions so you can consider=2E</p></li></ul></li><li style=3D"mar=
gin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-style: none; p=
adding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margi=
n-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/=
comment/438be757_debd9654?usp=3Demail">Patch Set #28, Line 26:</a> <code st=
yle=3D"font-family:monospace,monospace">the window is the caller&#39;s too;=
 the server path passes --hand-window=2E</code></p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">It&#39;s only the next =
patch that actually does something with --hand-window, right?</p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">(As a s=
ide note, it would probably have been batter to combine this commit and the=
 next=2E I keep going back-and-forth to check how the follow-up commit uses=
 these new APIs=2E)</p></li></ul></li><li style=3D"margin: 0; padding: 0;">=
<p>File src/openvpn/probe=2Eh:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/4=
9dad2b1_9536ecfd?usp=3Demail">Patch Set #28, Line 147:</a> <code style=3D"f=
ont-family:monospace,monospace"> * consumed as it is read=2E</code></p><p c=
lass=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Con=
suming the payload works for now, but once we add more TLVs that could come=
 back and bite us=2E Don&#39;t you want to iterate over the TLVs and do swi=
tch-case like handling instead?</p></li></ul></li><li style=3D"margin: 0; p=
adding: 0;"><p>File src/openvpn/probe=2Ec:</p><ul style=3D"list-style: none=
; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"ma=
rgin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/17=
42/comment/2033d82a_ec2749b7?usp=3Demail">Patch Set #28, Line 97:</a> <code=
 style=3D"font-family:monospace,monospace">probe_request_find(struct buffer=
 *payload, struct probe_request *req)</code></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">This is only used in pro=
be_request_check, should it be static? Or just integrated into _check?</p><=
/li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom=
: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/=
05ba913a_69ef80ab?usp=3Demail">Patch Set #28, Line 102:</a> <code style=3D"=
font-family:monospace,monospace">}</code></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">This also accepts probe reque=
sts with the optional bit set, while the rfc says it must be 0=2E Was that =
deliberate? I think it doesn&#39;t hurt, but maybe good to document=2E</p><=
/li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/1742?usp=3Demail">change 1742</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: ope=
nvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div =
style=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8=
c2f68c30 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1742 </d=
iv>
<div style=3D"display:none"> Gerrit-PatchSet: 28 </div>
<div style=3D"d=
isplay:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-open=
vpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: S=
teffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none=
"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Comment-Date: Wed, 02 Dec 2026 15:18:13 +0000 </div>
<d=
iv style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"dis=
play:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--oYL2bolmRlg=--


--===============1591814318238743581==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1591814318238743581==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1591814318238743581==--

