Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675BC606A331
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YHjzfeEg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PiiVRXPj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VP+WdQCs;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HMFGMi4h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v3gbg4U2Gggtth+RW8YBdqwXlJauGCiPUM8m9W0/iiY=; b=YHjzfeEgBaDUkuPydY9keEcIaq
	saNeVDwaBereRNbXKTCYFXlzVMZlf6Rtn1o72CHQGE9/xujd13TnuJvV4hnMbfh5z60BOs8L4oS7I
	wkwIqNEsNZ+YFFTnclOmixSCSiOXu5dAqvoyE6oplXx8K8fXSeI/i6eTJJzKLvPgZcBc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYoDI-000000002ST-42MN;
	Wed, 02 Dec 2026 17:33:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYoDH-000000002SN-444B
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:33:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pKMz8T6PopyWsLERThwFMLKkG48QbwjCjmNJWFUcK2s=; b=PiiVRXPjV9Dhnt8JVGTwe536sO
 XFoIdBHfYda8szjX7mCPct67OU43Cl+LMlvdaT6S0vfl3/93NWJtTp3JUxFSzIYF2uoMSBP2MfHgp
 hHwPl0w0FZ0xlCfTC2vQbS8/rZBtUupFOB0u1VKRB4Eeeke5YolBeMZ4BUDBmSAiw1uw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pKMz8T6PopyWsLERThwFMLKkG48QbwjCjmNJWFUcK2s=; b=VP+WdQCspAffEdS2LCRcPgEZrr
 QYtuBZgnisdu73ayKsux+86ot3H8fscdod/JHa7SLgniRyuh2duLGBxsIY+aCg0UaerHJSuPt8ohE
 ibt5vLpuhgSty2tB6La2UBH0PYDJagdITrgzrhCK4gddvzLRaqOBCDqh6ZlS6nnY1N4c=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYoDG-000000006Ye-1t9e for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:33:51 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so12766807f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 09:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796232824; x=1796837624; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pKMz8T6PopyWsLERThwFMLKkG48QbwjCjmNJWFUcK2s=;
 b=HMFGMi4hWYiinNXQsCWMZWHwT7MtT9dIWtkHXh+lFx3jd5cJTfBTVSSJHR98EH3pfL
 NeZhk2qIVJOIsvdtq0BN5TI3K1DpOIgnfC/if6CKVIeHS7Fk7CL2eI1JfEbKqHlr1g2N
 GM4M+OdLuoOU1vojFdbWxEFsLPiJrbBAX2tVCF95rJ8nQNYbs9hi2uz7Zbh6Iyu29P3Z
 9SS0XGf82e91VgU8LmbU80ejA3dWPvNzOo+HXVcBE+uwdBUOWUz7kr+/loLr0C+O6cve
 r9Rfmr2CdOoNiFQfafM5he1vUnXAJFVHwei0JZ4Ef8HLjBZrJSDZ5ixm2roHNpmAhOuW
 6i+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232824; x=1796837624;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pKMz8T6PopyWsLERThwFMLKkG48QbwjCjmNJWFUcK2s=;
 b=x43ViR4jWPQtP0d9L2E3B7kaLiCABs8nUv4DqkAy5IBYuj/a0eqtdt4WCbPTZnH6ud
 GIH3sbmVzNxR2nf6eU8lgXR4+zQD3v+wag0I1bqUHgBWFlJV/TgQE/bHa6p2Yxu3Kwo4
 nKnJgrOYAEEcF7l/NOQy0/SFPpjA1jhSexY7sPxpsJB4Kl/idVjOjktYEn6QZ1vM98F+
 gX5FVDQiXOs40kfm8ePi7jetiGe1grsT1x0PeIVxmDXJxCbNKl9IE53w7cdXPz77z7MI
 AiKu0ZcQ0moocx8/qgfkZZVmncSzbivNk5HRvJ12nTP4xOBD1Ix9edFMk+5YLqgxdNx9
 W+pA==
X-Forwarded-Encrypted: i=1;
 AL+hErHo1FySu7OHP6MVOfitR3cZerUHkxWK9pc2A1s5NzR6B5pGS/V7WfVSTT7+ke5YLngMnDMUfH1IlS8MFh7J@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8ElgaHuGsXOg+vYWnTqMR+jOUpHKquZXmXheDx2jEaxZYFBlc6
 VumUt15JbOkeF0CrlR+i/5SNQ9/RrwYXRxGQqL9XJ/GXxHCwWirPsExH0q9DgFjGzkTwUcIxSAh
 cDom0SH3Vs81g47pk7rU7TFOrVkJ6TEZ1omEF3GuYs9ae3Y83a8M3ZpyK3FKrPaETDF2C
X-Gm-Gg: AZFdTZc8qmTkRyb4R0PhlaWZiP3QgLxs5//TtTsRGNf50mpos3FqSg2StBj+7N5m9BI
 7qnOfviRbTEZD8T6rKpVV/KaQ6OBkIiGFCmRapMHxg9BBMMDAHOHceDDp4NTt8Pm9th0X6tuAzP
 4S0ik9tQuq//+L55tGG9FpS084npI5HDIXKnmqN1NUZo0tgjYOGbiY9QtQrrOAaKWYasEBlSsNZ
 olIpYLOJ4MBSfG6yCoNXI53kkqgcmihzPuBMcdO94VNzhLjCsnk9FVy7J8ji35xGEJGQ+CYe/sN
 Xdb5JLdgE83ejX4GEi13RwGnJWLgDRCKtKFI6fu5QQneykp060+35OePcoqog+xAFjIWNTZScJi
 gsMdN463S3LT/nBP3JCcXpTgkWjhWNPVBYmP5ToIT9jQbbidr/hsOdr7rjbkMi0B0cgW3xGjqxu
 TTgwQDuChxBLSh4Y2ZHKg8DiqEgSbwE5Glm6GwYWt2MG17dUfKjEZAtf7JGmXOU5a3Um4rNawdP
 WXU2slf2TxLDf5VGsIb0wfD39flyLM4YpTr97zF58vQ7P+L/crWpV/phcaVRcZTjPWox+/MCUHU
 a6hpluH7b+NjiMZNoGmuvkHQI1CFgIAl93sxvN/C8+/2qPchhoQ6P2QlJjhNXipikbL7sZq3MUt
 JCO/4zPSmoUlFFy9RTErCO7qoTNP8asmnAwRPe+z/qNU89DYSik/K8eUMGMs21Mpvv3eN+zXT7L
 TkLh+BzXJMthKo6A==
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id
 5b1f17b1804b1-4bb88829115mr858036735e9.35.1796232823705; 
 Wed, 02 Dec 2026 09:33:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906640a2sm689851725e9.0.2026.12.02.09.33.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:33:43 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 17:33:42 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 28
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 3023cab8d4925deb56179c1f23ec1c8361cfcae4
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 17:33:42 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <484a932aaf416b7976689d71bb48d1a8822a47c8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYoDG-000000006Ye-1t9e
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
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1531216540680400527=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1531216540680400527==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="j3F/DysFapc="; charset=UTF-8

--j3F/DysFapc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Ralf Lici, R=C4=83=
zvan Cojocaru, Steffan Karger=2E

Lev Stipakov has posted comments on this =
change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742=
?usp=3Demail )

Change subject: probe: Add probe request lookup and the pro=
be-reply decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 28:

(4 comments)

Commit Message:

https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1742/comment/dfe3a015_093f1388?usp=3Demail :
PS28, Line=
 26: the window is the caller's too; the server path passes --hand-window=
=2E
> It's only the next patch that actually does something with --hand-win=
dow, right? [=E2=80=A6]
Right, the follow-up does=2E Rewording to "a follow=
-up passes --hand-window on the server path"=2E I could squash if you prefe=
r=2E


File src/openvpn/probe=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1742/comment/938bbe04_f6ead448?usp=3Demail :
PS28, Line 147:  * consume=
d as it is read=2E
> Consuming the payload works for now, but once we add m=
ore TLVs that could come back and bite us=2E [=E2=80=A6]
find_tlv() already=
 iterates over all TLVs with ctrl_msg_tlv_next() and
picks out the type you=
 asked for; it goes to the end because "only once"
and "unknown mandatory r=
ejects" can't be decided early=2E

But you're right the rules are probe-spe=
cific and sit in a generic helper=2E Moved it out in #2395 on top - find_tl=
v() is gone, the walk and the two rules now live in probe=2Ec where they be=
long=2E


File src/openvpn/probe=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1742/comment/a3ee89a2_411b0b17?usp=3Demail :
PS28, Line 97: probe_re=
quest_find(struct buffer *payload, struct probe_request *req)
> This is onl=
y used in probe_request_check, should it be static? Or just integrated into=
 _check?
Only _check uses it today, but the find tests call it directly and=
 the next patch adds a public probe_reply_find() counterpart=2E


https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/b183d853_f0957955?usp=3Demai=
l :
PS28, Line 102: }
> This also accepts probe requests with the optional =
bit set, while the rfc says it must be 0=2E [=E2=80=A6]
Deliberate: the bit=
 says whether an unknown TLV may be ignored, so it carries nothing for a ty=
pe we do recognise=2E Will document that=2E



-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
Gerrit=
-Change-Number: 1742
Gerrit-PatchSet: 28
Gerrit-Owner: Lev Stipakov <lstipa=
kov@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Review=
er: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Em=
e>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: R=C4=83zvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Steffan Karger <steffan=
@karger=2Eme>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>=

Gerrit-Comment-Date: Wed, 02 Dec 2026 17:33:42 +0000
Gerrit-HasComments: Y=
es
Gerrit-Has-Labels: No
Comment-In-Reply-To: Steffan Karger <steffan@karge=
r=2Eme>

--j3F/DysFapc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Ralf Lici, R=C4=83zvan Cojocaru, S=
teffan Karger=2E </p>
<p>Lev Stipakov has posted comments on this change by=
 Lev Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1742?usp=3Demail">View Change</a></p><p>4 comments:</p><ul style=3D"list-=
style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Me=
ssage:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/dfe3a015_093f1388?usp=3De=
mail">Patch Set #28, Line 26:</a> <code style=3D"font-family:monospace,mono=
space">the window is the caller&#39;s too; the server path passes --hand-wi=
ndow=2E</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; marg=
in: 10px 0; padding: 0 10px;">It&#39;s only the next patch that actually do=
es something with --hand-window, right? [=E2=80=A6]</blockquote></p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Right,=
 the follow-up does=2E Rewording to &quot;a follow-up passes --hand-window =
on the server path&quot;=2E I could squash if you prefer=2E</p></li></ul></=
li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe=2Eh:</p><=
ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding:=
 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/1742/comment/938bbe04_f6ead448?usp=3Demail">Patch=
 Set #28, Line 147:</a> <code style=3D"font-family:monospace,monospace"> * =
consumed as it is read=2E</code></p><p><blockquote style=3D"border-left: 1p=
x solid #aaa; margin: 10px 0; padding: 0 10px;">Consuming the payload works=
 for now, but once we add more TLVs that could come back and bite us=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">find_tlv() already iterates over all TLVs with =
ctrl_msg_tlv_next() and<br>picks out the type you asked for; it goes to the=
 end because &quot;only once&quot;<br>and &quot;unknown mandatory rejects&q=
uot; can&#39;t be decided early=2E</p><p class=3D"blocks" style=3D"white-sp=
ace: pre-wrap; word-wrap: break-word;">But you&#39;re right the rules are p=
robe-specific and sit in a generic helper=2E Moved it out in #2395 on top -=
 find_tlv() is gone, the walk and the two rules now live in probe=2Ec where=
 they belong=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>F=
ile src/openvpn/probe=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px=
;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/a3ee8=
9a2_411b0b17?usp=3Demail">Patch Set #28, Line 97:</a> <code style=3D"font-f=
amily:monospace,monospace">probe_request_find(struct buffer *payload, struc=
t probe_request *req)</code></p><p><blockquote style=3D"border-left: 1px so=
lid #aaa; margin: 10px 0; padding: 0 10px;">This is only used in probe_requ=
est_check, should it be static? Or just integrated into _check?</blockquote=
></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-w=
ord;">Only _check uses it today, but the find tests call it directly and th=
e next patch adds a public probe_reply_find() counterpart=2E</p></li><li st=
yle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/b183d853_f=
0957955?usp=3Demail">Patch Set #28, Line 102:</a> <code style=3D"font-famil=
y:monospace,monospace">}</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">This also accepts probe requ=
ests with the optional bit set, while the rfc says it must be 0=2E [=E2=80=
=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; wo=
rd-wrap: break-word;">Deliberate: the bit says whether an unknown TLV may b=
e ignored, so it carries nothing for a type we do recognise=2E Will documen=
t that=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail">change 1742</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iafa9efc1c156974a=
d9f5752e9de810a8c2f68c30 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 1742 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 28 </div>=

<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmai=
l=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Co=
jocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf=
 Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karg=
er=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Comment-Date: Wed, 02 Dec 2026 17:33:42 +0000 </div>
<div style=3D=
"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none">=
 Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply=
-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

</body></html>
--j3F/DysFapc=--


--===============1531216540680400527==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1531216540680400527==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1531216540680400527==--

