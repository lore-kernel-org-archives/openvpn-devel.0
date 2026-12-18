Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF05606A6A4
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UFF2BJ0l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MP9HQUG0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HZ7r28sY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=RyJgawoO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y6eJ7e+tyBfNslzmQNHoFnenaLvTQMyPcWgGPCZtYOQ=; b=UFF2BJ0l3cfySKvKlr7pgV/+b9
	a2Hh0bYBskkE89EqCbYXNSJoKqZeSfO93OLvGC0t0A7atCN9u8tCP6Tiy8jtkowiV2ffgULDSPFn3
	VYC1p+B923jN6gfSr0YauEpso3OMr0gc8lOQTBED42YyxiPWEjYW3o49qvFJ+Wu/K23s=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZjU-000000000XT-3mgG;
	Fri, 18 Dec 2026 15:18:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZjT-000000000XK-2xGr
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:18:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JLgq4AoB4/prVY906pzN0/IPDj6tF4/QwB3Cfjxlg+M=; b=MP9HQUG0l73ueQektlhEndPLl3
 PptKtgYUmIcXnVMAz01tQ5VDTCKLREp9w2ZA4eV4N+teMu3GoZBw5whRkGFfAxbJPDlGOCFYy1+06
 PZqe1GoRQyjuXzKSjH/1YF36rK5MP1BKnW8KlvjXI8vDXv41Oq+ScZirfAKjS0SMn264=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JLgq4AoB4/prVY906pzN0/IPDj6tF4/QwB3Cfjxlg+M=; b=HZ7r28sY3wkyB/HCNcXp0Bi8dy
 XVnVsHhkozRXv2AdovpBf4x40edHnhNztcUHnevnRP6kwpdbojpMFSWmkOlazBODPScCUISv/Pn5r
 er9EiBZFbL8UGVcYlmQvQq/FAgCayPNhUAQ47CBG7LiFjj94SUX5sKvx2BfeIwvYAjkI=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZjQ-000000001Pf-3hec for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:18:55 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ee4098b973so114868f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797607126; x=1798211926; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JLgq4AoB4/prVY906pzN0/IPDj6tF4/QwB3Cfjxlg+M=;
 b=RyJgawoOeTeKSUhZ2tOee2h30OOr1dLo4WWThi2S8fA8By1sMcZIraOg7zQeNksL09
 77OKgZAeLCgQSygBSX184c2jtk0Uet2cGZTKZbFx3aNZwv40p6Qc73pr1fxgWZiyP1Hv
 5A2o0gg8y8tTUIPhMeDN0BtNvR6TiEXqkILJEiHb5Lx/grN/3evgixMAem3SQqd7iPYw
 GdgshDwQir6/z86PX3lNqBhPa2K7uUn09uddByoPUesjEtfwcIbkPj2y+fWEz7RPQ2vP
 8bhuCaSS/RpYWiM10DUt/ipNgEY8Nm8h9QtjLYRyw/Zqjed22HDosINDsYpoh8zlMoMT
 hbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607126; x=1798211926;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JLgq4AoB4/prVY906pzN0/IPDj6tF4/QwB3Cfjxlg+M=;
 b=gTu8LLw8g11yCJD70VFO0eNsG3w32kGhybQQxynhmlgoCKanNFUHn8+nNmrzRt1NZn
 zK9suS+/7TTwAY5pxxKEmCMU0Us5YA6CtvSGsnsJ5JpFEUln8F2crlLxpAxcTLhPVsyK
 7bnCj1/YqxXUo2IkN7VNzTG04yx5G/3/0o8bFQZRKxjh+BqUVQJ2/GbZxjlDTMXqv6no
 jCMErCkv6anX5MC5bojFRGSVskie/vjMQp34ERxWYqxX6qeR8WRa5CL7INVCpf8Z46OI
 IKZ2Xom5W88w2BpcB3aEpfAsLmFePeM/f+Ai3FFDM2Ykt+Il04a+wCvtj0izOPnOx/Qi
 GD8g==
X-Forwarded-Encrypted: i=1;
 AL+hErEm8IdCapE15In18QEapfoU1Ms9Kap+rFOAOXiA6OLFSXixCoLvyGpakinyYinSQahHU0E3X+nae2YwUPfi@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFNJLMZwxlgIVMScpOw0zgnwzLJygquSY56kxqGfXmMs18nN/Hh
 X6N621vYl8/hK3Sb6FZmwk++ibR6wRqmoaNPsT89THRsBWbjVWdCnZwY5HolEPYJOTdHFncO/+y
 t0Ee4cTy25UptN2jKmtPAe28ikRR+GBtm7E/uSJANuDlYluIjxUh2/QB6IdblSInn3mInYyabHw
 fpkIxHaw==
X-Gm-Gg: AZFdTZeKWeW0A0PM73O7K0X5KDotYE1khe4QJeqDUIMP0O+O/mwkgly2qWLlB68wkQu
 yQ5AVAsQyWkXkL6Fw7SG3pIbZU1HhqAVCrgw34iaNrw1blazmqQVex/Swu6Pq+dYPq+B0KitJE7
 fThUrKUMgPF4Nie4FAbU/aCpqyJPimG0SbFfVhB/6nzV3eCUiRFMo4L5PLWEwC+N5iLnV2NWc7Q
 TPJav6Lxsf1YSgqCzCPJuT7uxdO1/g1ojhLZopDmrv6RsXUkJE3HmOSSkKIxMmIMp4zv0V3LkSC
 WdSSaSJ+UqKPEvzkaXBHM055mkNOwPdXLyHqsLbAGKQRZgHIH4SsTXVkhWg02cu/WLVSbdQrU6p
 /KySYUsL88WhIYTXsmsHy4NSXRBdwvhqKoG9rB4tKMuv33KrfUHr0H992FD9sKqkfKD9NfFr02B
 6CiFi4t3hjwGmH6g7uZhERDxzzC3EFvuPIF+/pq9ZYnnc+fPQxLwnFSgC3Rs1u3y0jJ/V01Fp7w
 GgrZvBJFYUTQMIDl1Zwg2+4tr8h0sR6yp60/b5ptVaAhA7gVsn9DnHf/eqBmlGaBdl1gsESuuC6
 rX51+0Kei4QdoAqffzRnNua+ukjHgf5UmpX9mct+VXICXifkviXA28vCTaGykX3semcq713Y0uJ
 yjJSH6xGVVQi37T3Tirsl5qpM5tbhFlngxFS4mPZPTMlRuXsW403icUyRTlsci2EQ9a+pfE82Ll
 +jNdaphcyGTaST2AeTb8Z0u/yYEZPTEohu1URcHw==
X-Received: by 2002:a05:6000:603:b0:4b7:760c:71ac with SMTP id
 ffacd0b85a97d-4ec1cfe4e8fmr10536767f8f.24.1797607126107; 
 Fri, 18 Dec 2026 07:18:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0681b1f9sm11994858f8f.55.2026.12.18.07.18.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:18:45 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:18:44 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
X-Gerrit-Change-Number: 2095
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2095?usp=email>
X-Gerrit-Commit: 5f0011a415498b50ed3e55f4a89fb2bdd30e8382
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 15:18:44 +0000
In-Reply-To: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
References: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNjQxNzcyMDAwLkllY2RmOGM3OWIyYTNhYWJmMjY0NzZjN2EzNmM0YjEzMmZjZWY5ZTQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8ebb82759fe0364ae6f096bde20f6d4f06018301-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xeZjQ-000000001Pf-3hec
Subject: [Openvpn-devel] [S] Change in openvpn[master]: init: simplify
 management_callback_send_cc_message()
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1978777237357563368=="
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1978777237357563368==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Rt4OOiyLFR0="; charset=UTF-8

--Rt4OOiyLFR0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail )

Change=
 subject: init: simplify management_callback_send_cc_message()
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment=
)

File src/openvpn/init=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
095/comment/2fef8cec_3507a40d?usp=3Demail :
PS2, Line 307:     if (buf_prin=
tf(&buf, "%s", command) && (!parameters || buf_printf(&buf, ",%s", paramete=
rs)))
> I agree that this is technically correct, but I find "function call=
s with side effect in a nested bo [=E2=80=A6]
Done



-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45=

Gerrit-Change-Number: 2095
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Fri, 18 Dec 2026 15:18:4=
4 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: =
Gert Doering <gert@greenie=2Emuc=2Ede>

--Rt4OOiyLFR0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>R=C4=83zvan Coj=
ocaru has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/init=2Ec:</p><ul =
style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 =
0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2095/comment/2fef8cec_3507a40d?usp=3Demail">Patch Se=
t #2, Line 307:</a> <code style=3D"font-family:monospace,monospace">    if =
(buf_printf(&amp;buf, &quot;%s&quot;, command) &amp;&amp; (!parameters || b=
uf_printf(&amp;buf, &quot;,%s&quot;, parameters)))</code></p><p><blockquote=
 style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I =
agree that this is technically correct, but I find &quot;function calls wit=
h side effect in a nested bo [=E2=80=A6]</blockquote></p><p class=3D"blocks=
" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul=
></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2095?usp=3Demail">change 2095</a>=2E To unsubscribe, or for help wr=
iting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2095?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9=
e45 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2095 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer=
: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 15:18:44 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"=
> Comment-In-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
=

</body></html>
--Rt4OOiyLFR0=--


--===============1978777237357563368==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1978777237357563368==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1978777237357563368==--

