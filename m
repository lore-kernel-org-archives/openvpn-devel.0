Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970F8606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bgNuef3j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O7xPi/pX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VsvVz/+c;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Ga2/6Ctr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8yHu5EA8vZWLv+zjNdJeMsObKvKHmCwOqMdBEtk4r3I=; b=bgNuef3jAUiyWDoQuOq37ufnYw
	vPBLI3SIjOuXWPMpdlBz4KELfokhk5UasnnGPkivT2PyyPVcIE96VmqJL8W0mrQ2e2F+9TvtOR2Fn
	qRMIFzoStHjoim9ru5TeNk+lXPPT2Zu36TH/cp8cF1UlVp48e2nFCmI/Ic3JB3aQP1y4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaGz4-000000002R2-2zsD;
	Sun, 06 Dec 2026 18:29:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaGyx-000000002Qr-0SMQ
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:29:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QD6Z4J2Tm8xDr9Vam2S0LVoxRQS909El/+0DYxDnd0w=; b=O7xPi/pXsDAg5jasQ3pVfJS37k
 tUC6/l4/bNrietd+ZRNmhQ9Nhgc0kGGgIW1zPTl+EdfgQDDwAgTnmkGKqAW3/DvSw7nZVJv2L902K
 69oFFsuIO/ETeXu6l6AuOVM9vspT8pEvmlbBykTDDTmijSFepReMLkzg0Uo/A00C77Q0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QD6Z4J2Tm8xDr9Vam2S0LVoxRQS909El/+0DYxDnd0w=; b=VsvVz/+cnbOpruwP8BK4UDQy7p
 KzyEZnrn7+b9UanHZAv7bzf8EXuyGNFEYQ2WOso29HHB4gldbRCMHBVBZ7+UXMgVdSvqAmLm91UcT
 gUYLSH/8cX24JKKpX1h34BBsBcwiN5Zoovb7gBJawow1+o84ZTaV1EsNHO45a6gytm18=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaGyw-000000001dh-1okw for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:29:07 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so17247445e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796581740; x=1797186540; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QD6Z4J2Tm8xDr9Vam2S0LVoxRQS909El/+0DYxDnd0w=;
 b=Ga2/6CtrqIBgXXiG2pLARKkXayPKwv9uT8ce/5rRzGTf8+6q75/842pT3dE9GpDcUK
 dUnC+5gAs4McXon5tpQsi8/qYO3qRyImjKYXeXEyaDSL9gyAyRpqY7gva3jGUNCh3aBu
 OxT/tGEC9+DUkz/PVkvPfNQEiAVnUBsdYPYfXlfKMorKk5xAbj8OQdm+g5VhUumo4hgj
 ACBWx+CjDu0sADjWLjmdmoWRrJtPFJJaYsPI91zpt+6Tr+3frlhcKua2fZXfRrMDjtZO
 eW1svKaZK3uzYJif0YouLS5gHFI+B5oKDtueZLqxHEqKmi/K6Em95vOkP4RqNCVXlolx
 i+fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796581740; x=1797186540;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=QD6Z4J2Tm8xDr9Vam2S0LVoxRQS909El/+0DYxDnd0w=;
 b=JqFOltBFg24DJ/lKK4MWYvUXRh0UaGtI/ntksyujmobgCqPclhwlgt8Su61XwYKes6
 lz2Pcgk/5XSD73WrCIXgLAhfGWhZGp28TlxYaXJweWJsurrUkmLuR1GxjjDG3OJmkV48
 E/2qgLUi28Hk/Q59aWOU4eQj7eCczNcZhSdLu2R9qrKsMVmL01F7b7F2yNZ1jSt9IQKs
 i6Lm7bxFTCZ8NmnblGNhSq8abrPh6K6IA6o2vrcyl6kH6Cbctw9Y2Zv2sLxRlI49iaKp
 +BBMuNAFAGPlzkXE8Cn9hykQ4OPKgzGk5BQurAem32HdOvRLZMipP+z13scLsmEjA/+2
 bqCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFgrIxomleyfHRMuwdVJRM3/j5HbF69F4HtjYDhXEgZBLEwbZ0wKEwOcBSW5vQAntNkY2vx6Q1eEevh3Sis@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9jhOd9fzWFeWuKHf0ReXYe/XbADcstTHaWTVY5nXkAnoJMexr8
 jVcODDnxmvXagC7YqGd100wQROQuYy+pSUy8rcHIz4ick5OV4Q16dEoho5tKOtG5q1ZfAiyZRYe
 d22m47hPPv4yzzPuYSBGkeaM1KR9if998nF6w6y8rV1K7em74jXLNZqFpvBPLHJvNqsF7RD59JE
 Ml4/gKrQ==
X-Gm-Gg: AZFdTZcBx9GnMOo6FwErpJMUwYccZMLvGx+/+bvBVKS8VQJf8cImbg6tG6Kj7wn8/zi
 5WiSaxSkZty1rO/VtewzSHtKozTaxmDSShm6NYkeETaHjZ0RKDbMf0dWlk90R98nqqjacxBYc8L
 hooJlv7LrpLkwboveIJ9OQWneuK1J01+6gQyl2La6CPZs0ezaH8/TwYECGq7f46aZzhdUUvGLZb
 G9EbIxwvB8I45sF8AShyQUI+A1aHjSj275T/wH+Qs2aYy773WAANBM14gMvlMKnPZBX5kxJSWUp
 N+j9iIPXS3qpmNEX4oq6PzN/POn40gvF9RFf8yVxGwCoEj6hxFLmQgR37AmQFKlV9d99nPhWg27
 rL1pgC/CFOKokQNR7NczBBHi7tn5ZXHriiPpZn4KRKu832iY4isYZarzHzuARgZ6WpWpSlJZ83w
 PBowBDxkRgFSeZ8tnS6Z5F15uuG2SnKM2fNCSzi8s7LKwfc8aWOqmeJ0Fljhv4JAlGCN6gZZ3V+
 h99XCjw6xsNWaNetD6iAq35ZdMJueZtjHwOwkRIFyaVjni06v9fJtAFsbdq8PCEWhKPDmnegsd9
 CyNiXFnAsxR8z7c4fX38KjxM/JLCRfqTJXzchXDvkD4Rrzgeiyg3JkE1CODOZDcTwl0tthcl4cB
 i/I7+y7mhjAq2LhQb4jfDpgPcRWdNh4ScJ3TvMfH78ZtvevR3Y0srnOYRCmIH0SEmtC+Vh5v23Q
 i+SLk9Jto+Wy7zAg==
X-Received: by 2002:a05:600c:3ac5:b0:4bb:647d:dabe with SMTP id
 5b1f17b1804b1-4bbeb6fc0e2mr163439485e9.3.1796581739748; 
 Sun, 06 Dec 2026 10:28:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm322001435e9.10.2026.12.06.10.28.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:28:59 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:28:57 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c535
X-Gerrit-Change-Number: 2150
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2150?usp=email>
X-Gerrit-Commit: 018c5b85800d8c11d29933e9b38996cbd7f6af42
X-Gerrit-Comment-Date: Sun, 6 Dec 2026 18:28:57 +0000
In-Reply-To: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
References: <gerrit.1794064436000.Ie9b2723486214232aad33991b267dc0ff4d1c535@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDY0NDM2MDAwLkllOWIyNzIzNDg2MjE0MjMyYWFkMzM5OTFiMjY3ZGMwZmY0ZDFjNTM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7de6637a47899525053cd940f2e5110cdfc70ae9-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaGyw-000000001dh-1okw
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: add
 route_exec() for the per-OS route commands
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2100971771039058950=="
X-Spam-Status: No, score=-2.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2100971771039058950==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2Fhq0CRM6YU="; charset=UTF-8

--2Fhq0CRM6YU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail )

Change=
 subject: route: add route_exec() for the per-OS route commands
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comm=
ent)

Patchset:

PS3: 
can you rebase on top of the now-merged freebsd rout=
e patches?  I haven't tried applying it, but I'm fairly sure it won't work=
=2E=2E=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2150?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comm=
ent
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie9b272=
3486214232aad33991b267dc0ff4d1c535
Gerrit-Change-Number: 2150
Gerrit-PatchS=
et: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comm=
ent-Date: Sun, 06 Dec 2026 18:28:57 +0000
Gerrit-HasComments: Yes
Gerrit-Ha=
s-Labels: No

--2Fhq0CRM6YU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2150?usp=3Demail">View=
 Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p sty=
le=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2150?tab=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=
=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">can you=
 rebase on top of the now-merged freebsd route patches?  I haven&#39;t trie=
d applying it, but I&#39;m fairly sure it won&#39;t work=2E=2E=2E</p></li><=
/ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2150?usp=3Demail">change 2150</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2150?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn =
</div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ie9b2723486214232aad33991b267dc0ff4d1c=
535 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2150 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display=
:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Gert=
 Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"=
> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; =
</div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru =
&lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Sun, 06 Dec 2026 18:28:57 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--2Fhq0CRM6YU=--


--===============2100971771039058950==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2100971771039058950==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2100971771039058950==--

